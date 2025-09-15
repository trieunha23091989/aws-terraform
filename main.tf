provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_instance" "example" {
  ami           = "ami-086a02c6a6b50051d"
  instance_type = "t2.micro"
  #key_name        = aws_key_pair.example_keypair.key_name
  subnet_id       = aws_subnet.example_subnet.id
  security_groups = [aws_security_group.example_sg.id]
  tags = {
    Name = "example-instance"
  }
  # Các thuộc tính khác của EC2 instance
  # ...
  # Key pair
  # resource "aws_key_pair" "example_keypair" {
  # key_name   = "example-keypair"
  #public_key = file("~/.ssh/id_rsa.pub")  # Thay đường dẫn đến public key

}

#VPC
resource "aws_vpc" "example_vpc" {
  cidr_block = "10.0.0.0/16"
}

# Subnet
resource "aws_subnet" "example_subnet" {
  vpc_id     = aws_vpc.example_vpc.id
  cidr_block = "10.0.1.0/24"
}

# Security group
resource "aws_security_group" "example_sg" {
  vpc_id = aws_vpc.example_vpc.id

  # Mở port 22 & 80
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
