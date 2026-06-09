From: "giggio" <giggio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rpi-imager: Startup failure on 26.05, x86_64-linux
Date: Tue, 09 Jun 2026 17:55:54 +0000
Message-ID: <529793.c4662522172@nixpkgs.nixlore.dev>
In-Reply-To: <529793@nixpkgs.nixlore.dev>
References: <529793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/529793#issuecomment-4662522172
X-GitHub-Login: giggio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error also happens on the stable 26.05 branch.
Workaround for now, run it on 25.11:

```bash
nix-shell -p rpi-imager -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-25.11.tar.gz
```
