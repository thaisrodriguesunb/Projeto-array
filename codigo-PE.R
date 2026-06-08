### Baixando os pacotes utilizados.
# Caso o pacote desejado não esteja instalado, a função p_load o instalará. 
if (!require("pacman")) install.packages("pacman")
pacman::p_load("reshape2", "tidyverse")


### Lendo o banco de dados das respostas nas provas de PE em 1/2019 
dados.tidy <- read_csv2("dados/Banco_respostas.csv")
guess_encoding("dados/Banco_respostas.csv")

dados.tidy <- read_csv2("dados/Banco_respostas.csv")
View(dados.tidy)

guess_encoding("dados/Banco_respostas.csv")

dados.tidy <- read_csv2(
  "dados/Banco_respostas.csv",
  locale = locale(encoding = "ISO-8859-1")
)
View(dados.tidy)


### Gráfico
ggplot(dados.tidy, aes(Nota_prova)) + geom_bar()
ggsave("figuras/notas-histograma.png")


### Arrays
x <- array(data = 1:24, dim = c(3, 4, 2))
x

dimnames(x) <- list(
  str_c("L", 1:3),
  str_c("C", 1:4),
  c("A", "B")
)

x
x[1, , ]
x["L1", , ]
x["L1", , , drop=F]

sum(x)


### Transformando os dados de dataframe para um array tridimensional
dados.array <- acast(dados.tidy, 
                     Matricula ~ Questao ~ Numero.prova, 
                     value.var="Acertou")


### Vizualizando alguns dados
dim(dados.array)
dados.array[1,1,1]
dados.array[1,,]
dados.array[1:10,,]


### Substituindo os valores indisponíveis por zero e dando nome às entradas
dados.array[is.na(dados.array)] <- 0
dimnames(dados.array)
dimnames(dados.array)[[2]] <- str_c("Questao_", 1:10)
dimnames(dados.array)[[3]] <- str_c("Prova_", 1:4)
dimnames(dados.array)


### Calculando a nota de cada aluno em cada prova
notas.provas <- apply(dados.array, MARGIN=c(1, 3), FUN=sum)
head(notas.provas)


### Calculando a média por prova
apply(dados.array, 3, mean)


### Rotacionando um array
# Suponha que o interesse está na visualização da matriz de cada aluno
dados.array[1:2, , ]
aperm(dados.array[1:2, , ], c(2,3,1)) 



## Git
library(usethis)
use_git_config(user.name = "Thais", user.email = "thaisrodrigues@unb.br")
