From: "Elec3137" <Elec3137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: silently fails to `--upgrade` on systems without channels
Date: Thu, 09 Apr 2026 00:49:07 +0000
Message-ID: <508102.c4210705812@nixpkgs.nixlore.dev>
In-Reply-To: <508102@nixpkgs.nixlore.dev>
References: <508102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/508102#issuecomment-4210705812
X-GitHub-Login: Elec3137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On second thought, perhaps `--upgrade` should simply run something akin to:
```sh
pushd /etc/nixos
nix flake update
popd
```
when it's using a flake?
