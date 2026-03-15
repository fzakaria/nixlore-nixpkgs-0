From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladybugdb: 0.14.2 -> 0.15.1
Date: Sun, 15 Mar 2026 05:56:22 +0000
Message-ID: <496288.c4062321048@nixpkgs.nixlore.dev>
In-Reply-To: <496288@nixpkgs.nixlore.dev>
References: <496288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496288#issuecomment-4062321048
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hash has changed in the meantime, apparently:
```
$ nix build -f. ladybugdb.src
error: hash mismatch in fixed-output derivation '/nix/store/lf1gi8y15w3bkbdblvzh2ykhm7kgz65w-source.drv':
         specified: sha256-wqvX6yPhh1CbviPgcRW4XOmNjLe5s9FaqHYDFs7GQOg=
            got:    sha256-inchrklH7X3k+oaObJ0eXIfA9sTga7xGo0NAtRmM3Zc=
```
https://hydra.nixos.org/build/324053566
