From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Wed, 06 May 2026 12:12:43 +0000
Message-ID: <517250.c4387778552@nixpkgs.nixlore.dev>
In-Reply-To: <517250@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#issuecomment-4387778552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This mostly reimplements the service definitions from the blueman package in nix (removing the `systemd.packages` option previously used in the module), with only notable difference being that now the blueman-applet service will run on startup.

We can set additional options in systemd.services and they are being created as drop ins, no need to copy everything.
