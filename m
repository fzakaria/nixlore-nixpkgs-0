From: "S0AndS0" <S0AndS0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_prettier_3.6.2_=E2=86=92_3.8.1?=
Date: Sat, 04 Apr 2026 15:55:42 +0000
Message-ID: <488495.c4187313298@nixpkgs.nixlore.dev>
In-Reply-To: <488495@nixpkgs.nixlore.dev>
References: <488495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/488495#issuecomment-4187313298
X-GitHub-Login: S0AndS0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MartenBE `pkgs.prettier` is where I'm currently getting it from, not `.nodePackages`
```bash
nix repl --impure --expr '{ pkgs = (import <nixpkgs> { }).pkgs; }'
```
```nix
pkgs.prettier.meta.name
#> "prettier-3.6.2"
```
As for updates; #490347, which does the version bumping, is marked (at the moment) as a "Draft" but looks good to me
