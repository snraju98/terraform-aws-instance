variable "project" {
    type = string
}

variable "environment" {
    type = string
}

variable "component" {
    type = string
}

variable "instance_type" {
    default = "t3.micro"
    type = string 
    
    validation {
    condition     = contains(["t3.micro", "t3.small","t3.medium"], var.instance_type)
    error_message = "Imstance type should be neither t3.micro or t3.small or t3.medium"
  }
}

variable "sg_ids" {
  type = list
}

#optional
variable "ec2_tags" {
    default = {}
    type = map
}