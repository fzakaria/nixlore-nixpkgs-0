From: "wolcen" <wolcen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: make docker-buildx available
Date: Fri, 27 Feb 2026 10:56:09 +0000
Message-ID: <494539.c3972204846@nixpkgs.nixlore.dev>
In-Reply-To: <494539@nixpkgs.nixlore.dev>
References: <494539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494539#issuecomment-3972204846
X-GitHub-Login: wolcen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked here! Thanks.
```shell
[nix-shell:~/Source/nixpkgs]$ ./result/bin/ddev utility dockercheck
Docker platform: linux-docker
docker buildx version v0.31.1
Using Docker context: default
Using Docker host: unix:///var/run/docker.sock
docker-compose: v5.0.2
Docker version: 29.2.1
Docker API version: 1.53
Able to run simple container that mounts a volume.
Able to use internet inside container.
docker buildx is working correctly (trivial build succeeded)
Docker authentication is configured correctly
```
