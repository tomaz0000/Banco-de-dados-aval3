CREATE TABLE cliente (
idCliente INT PRIMARY KEY AUTO_INCREMENT,
nomeCliente VARCHAR(50) NOT NULL,
cpfCliente CHAR(11) NOT NULL UNIQUE
);
 
CREATE TABLE funcionario (
idFuncionario INT PRIMARY KEY AUTO_INCREMENT,
nomeFuncionario VARCHAR(50) NOT NULL,
cpfFuncionario CHAR(11) NOT NULL UNIQUE,
celularFuncionario CHAR(11) NOT NULL
);
 
CREATE TABLE equipamento (
idequipamento INT PRIMARY KEY AUTO_INCREMENT,
nomeequipamento VARCHAR(50) NOT NULL,
qtd INT NOT NULL,
valorHora DECIMAL(5,2) NOT NULL
);
 
CREATE TABLE aluguel (
idaluguel INT PRIMARY KEY AUTO_INCREMENT,
idFuncionario INT NOT NULL,
idCliente INT NOT NULL,
dataHoraRetirada DATETIME NOT NULL,
dataHoraDevolucao DATETIME,
valorPagar DECIMAL (10,2),
valorPago DECIMAL (10,2),
pago BIT,
formaPagamento VARCHAR(50),
qtVezes INT,
CONSTRAINT fk_aluguel_funcionario FOREIGN KEY (idFuncionario)
REFERENCES funcionario(idFuncionario),
CONSTRAINT fk_aluguel_client FOREIGN KEY (idCliente)
REFERENCES cliente(idCliente)
);
 
CREATE TABLE aluguelEquipamento (
idaluguelEquipamento INT PRIMARY KEY AUTO_INCREMENT,
idequipamento INT NOT NULL,
idaluguel INT NOT NULL,
valorItem DECIMAL (10,2) NOT NULL,
valorUnitario DECIMAL (10,2) NOT NULL,
qtd INT,
CONSTRAINT fk_aluguelEquipamento_equipamento FOREIGN KEY (idequipamento)
REFERENCES equipamento(idequipamento),
CONSTRAINT fk_aluguelEquipamento_aluguel FOREIGN KEY (idaluguel)
REFERENCES aluguel(idaluguel)
);
 
INSERT INTO cliente(nomeCliente,cpfCliente,email,cidade,estado,cep,tipoLogradouro,nomeLogradouro,numero,complemento)
VALUES
('Donald','32165498700','donald@uol.com.br','Santos','SP','11030001','Rua','das Gaivotas','125','Casa'),
('Margarida','45612378955','margarida@uol.com.br','São Vicente','SP','11320010','Avenida','Flor de Maio','88','Apartamento 12'),
('Patinhas','78965412399','patinhas@uol.com.br','Florianópolis','SC','88015200','Rua','dos Pinhais','410','Casa'),
('Huguinho','14523698701','huguinho@gmail.com','Santos','SP','11050040','Rua','Dom Duarte','233','Apartamento 21'),
('Luizinho','25896314785','luizinho@gmail.com','Praia Grande','SP','11700450','Avenida','Atlântica','915','Apartamento 35'),
('Zezinho','96385274112','zezinho@gmail.com','São Vicente','SP','11350020','Rua','Itororó','56','Casa'),
('Pardal','35795125899','pardal@uol.com.br','Santos','SP','11040030','Rua','Pedro Lessa','725','Casa'),
('Zé Carioca','65478932177','zecarioca@uol.com.br','Rio de Janeiro','RJ','20230015','Rua','das Palmeiras','50','Casa'),
('Mickey','78541236944','mickey@hotmail.com','Recife','PE','50030020','Avenida','Boa Viagem','1420','Apartamento 402'),
('Minie','98745632170','minie@gmail.com','Recife','PE','50060230','Rua','Aurora','98','Apartamento 18'),
('Pateta','12378965420','pateta@gmail.com','Curitiba','PR','80010030','Rua','XV de Novembro','111','Apartamento 15'),
('Branca de Neve','65412398711','brancadeneve@hotmail.com','São Joaquim','SC','88600000','Rua','das Neves','74','Apartamento 03'),
('Aladin','78912365488','aladin@gmail.com','Belém','PA','66010050','Travessa','Nazaré','301','Apartamento 11'),
('Cinderela','96374125833','cinderela@hotmail.com','Goiânia','GO','74000020','Rua','dos Sonhos','400','Casa'),
('Mulan','35715948622','mulan@gmail.com','Rio das Ostras','RJ','28890000','Rua','do Luar','182','Apartamento 22'),
('Moana','85245697130','moana@gmail.com','Paraty','RJ','23970000','Avenida','das Águas','377','Apartamento 02'),
('Asnésio','95135725860','asnesio@uol.com.br','Belo Horizonte','MG','30110020','Rua','Minas Gerais','295','Apartamento 13'),
('Maga Patalógica','75395145699','magapatalogica@gmail.com','Cubatão','SP','11510050','Rua','São Paulo','55','Apartamento 24'),
('Capitão Boeing','85274196310','capitaoboeing@uol.com.br','Manaus','AM','69005100','Rua','Amazonas','101','Casa'),
('Pão Duro Mac Money','78965425871','paoduro@ig.com.br','Osasco','SP','06010120','Rua','dos Economistas','12','Apartamento 44');
 
INSERT INTO funcionario(nomeFuncionario,cpfFuncionario,celularFuncionario)
VALUES
('Cebolinha','32165498711','91030001'),
('Cascão','32165498701','98030001'),
('Chico Bento','32165498702','18030001');
 
INSERT INTO equipamento(nomeequipamento,qtd,valorHora)
VALUES
('Cadeira 02 posições','50','2.00'),
('Cadeira 04 posições','100','3.50'),
('Guarda Sol P','40','2.00'),
('Guarda Sol G','60','3.00'),
('Mesinha','30','1.50');
 
 
 SELECT * FROM cliente
 
ALTER TABLE cliente ADD(
email VARCHAR(50) NOT NULL,
cidade VARCHAR(50) NOT NULL,
estado CHAR(2) NOT NULL,
cep CHAR(8),
tipoLogradouro VARCHAR(15) NOT NULL,
nomeLogradouro VARCHAR(50) NOT NULL,
numero VARCHAR(6) NOT NULL,
complemento VARCHAR(30)
);

/*1.Criar um aluguel de equipamento para o mês de novembro
 (qualquer data e hora), qualquer equipamento, qualquer funcionário
  e qualquer cliente, mas cujo pagamento não tenha sido feito (ficou em aberto).*/
INSERT INTO aluguel
(idFuncionario, idCliente, dataHoraRetirada, pago)
VALUES (1, 1, '2024-11-10 14:00:00', 0);

INSERT INTO aluguelEquipamento
(idequipamento, idaluguel, valorItem, valorUnitario, qtd)
VALUES (1, 1, 10.00, 2.00, 5);



/*2.Listar nome de todos os funcionários, cpf e os aluguéis feitos por ele 
(apenas a data e que equipamento alugou). */
SELECT f.nomeFuncionario, f.cpfFuncionario, a.dataHoraRetirada, e.nomeequipamento
FROM funcionario f
LEFT JOIN aluguel a ON a.idFuncionario=f.idFuncionario
LEFT JOIN aluguelEquipamento ae ON ae.idaluguel=a.idaluguel
LEFT JOIN equipamento e ON e.idequipamento=ae.idequipamento;


/*3.Listar nome do cliente, cpf, datas que ele esteve na praia, quem atendeu este
cliente, tudo isto, ordenado por data, da mais nova para a mais antiga
, apenas no mês de DEZ24.  */
SELECT cliente.nomeCliente, cliente.cpfCliente, aluguel.dataHoraRetirada, funcionario.nomeFuncionario
FROM cliente
JOIN aluguel ON aluguel.idCliente = cliente.idCliente
JOIN funcionario ON funcionario.idFuncionario = aluguel.idFuncionario
WHERE aluguel.dataHoraRetirada LIKE '2024-12%'
ORDER BY aluguel.dataHoraRetirada DESC;

/*4.Lista do nome dos equipamentos que foram mais alugados em ordem decrescente, do equipamento mais alugado para o menos alugado.
 Equipamentos não alugados devem sair no relatório. */
SELECT e.nomeequipamento, COUNT(ae.idaluguel) AS total
FROM equipamento e
LEFT JOIN aluguelEquipamento ae ON e.idequipamento = ae.idequipamento
GROUP BY e.nomeequipamento
ORDER BY total DESC;


/*5.Listar a arrecadação bruta da barraca de praia entre Natal e Ano Novo.*/
SELECT SUM(valorPago) FROM aluguel
WHERE dataHoraRetirada BETWEEN '2024-12-25' AND '2024-12-31';



/*6.Reajustar preço por hora de todos os equipamentos em 10%.
*/
UPDATE equipamento
SET valorHora = ROUND (valorHora * 1.10,2);
/*o round vai arredondar os numeros para as 2 casas decimais*/



/*7.Listar a quantidade de clientes que pagaram utilizando determinada forma de pagamento, em ordem crescente, do método mais usado para o menos usado. Também é necessário que pagamentos não realizados sejam apontados. 
*/
SELECT formaPagamento, COUNT(*) 
FROM aluguel 
GROUP BY formaPagamento
ORDER BY COUNT(*) ASC;
/*todos os alugueis ate os que nao foram pagos */

/*8.Listar quanto a barraca faturou por dia, em cada um dos dias do mês de dezembro apenas. 
*/
SELECT DATE(dataHoraRetirada) AS dia, SUM(valorPago)
FROM aluguel
WHERE dataHoraRetirada LIKE '2024-12%'
GROUP BY dia;



/*9.Excluir o pagamento e todas as referências 
a ele criadas no item 1. Se tentar excluir direto da
 tabela aluguel teremos um problema? Por que isto ocorre? 
 Como resolver (escrever o código usado)?
*/

 /*se excluirmos direto da tabela aluguel vai dar erro porque aluguel_equipamento pertence ao aluguel(pois aluguel_equipamento esta usando como chave estrangeira a chave primaria da tabela aluguel)
 entao é nescessario excluir primeiro a da chave estrangeira(ou aluguel_equipamento) que é o filho  e depois o pai(chave primaria ou aluguel )*/

SELECT * FROM  aluguelequipamento;
SELECT * FROM  aluguel;

DELETE FROM aluguelEquipamento WHERE idaluguel >1;
DELETE FROM aluguel WHERE idaluguel >1;


/*10.Listar todos os equipamentos que tiveram a quantidade de aluguéis
 inferiores a 5 unidades, durante o mês de DEZ24.
*/

SELECT e.nomeequipamento, COUNT(ae.idaluguel) AS total
FROM equipamento e
LEFT JOIN aluguelEquipamento ae ON ae.idequipamento=e.idequipamento
LEFT JOIN aluguel a ON a.idaluguel=ae.idaluguel
  AND a.dataHoraRetirada LIKE '2024-12%'
GROUP BY e.nomeequipamento
HAVING total < 5;


