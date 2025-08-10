From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: mark broken on darwin
Date: Sun, 10 Aug 2025 11:22:19 +0000
Message-ID: <429713.c3172558476@nixpkgs.nixlore.dev>
In-Reply-To: <429713@nixpkgs.nixlore.dev>
References: <429713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429713#issuecomment-3172558476
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I was able to build `n8n` on `aarch64-darwin` using the latest `nixpkgs-unstable` (58025d9858835fd31c34bdc820e084c48588ff22)

```sh
> NIXPKGS_ALLOW_UNFREE=1 nix build --impure .#n8n

> ./result/bin/n8n --version                     
1.104.1

> nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.4.0, macOS 15.4.1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/bbf3y69mpkma10l497hagr3amwh12rgx-source`
```
