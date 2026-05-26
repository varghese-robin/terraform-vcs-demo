terraform {
  required_version = "1.15.4"

  cloud {  
    organization = "Robin-MongodB"
    workspaces {
      name = "cli-workspace"
    }
  } 
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-west-2"
}

resource "aws_instance" "demo" {
  ami           = "ami-0b4c7755cdf0d9219"
  instance_type = "t3.micro"

  tags = {
    Name        = "terraform-demo"
    Environment = "dev"
    ManagedBy   = "terraform",
  }

  lifecycle {
    ignore_changes  = [tags]
  }
}

output "instance_id" {
  value = aws_instance.demo.id
}

output "instance_public_ip" {
  value = aws_instance.demo.public_ip
}