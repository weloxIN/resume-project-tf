terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "nginx" {
  name = "nginx:alpine"
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name = "resume-tf"
  ports {
    internal = 80
    external = 8081
  }
  volumes {
    host_path = "/home/vboxuser/resume/index.html"
    container_path = "/usr/share/nginx/html/index.html"
  }
}
