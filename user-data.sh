#!/bin/bash
set -e

yum update -y

# Instalar Docker
yum install -y docker

# Iniciar Docker
systemctl start docker
systemctl enable docker

# Esperar a que Docker esté listo
sleep 10

# Permitir que ec2-user use Docker (aplica para sesiones futuras)
usermod -aG docker ec2-user

# Descargar imagen
docker pull estephanc/hola-mundo-web:latest

# Ejecutar contenedor
docker run -d \
  --name frontend \
  -p 80:80 \
  --restart always \
  estephanc/hola-mundo-web:latest
