From: "x10an14" <x10an14@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: 1.0.4 update broke the app entirely
Date: Tue, 17 Mar 2026 13:47:36 +0000
Message-ID: <500198.c4075090556@nixpkgs.nixlore.dev>
In-Reply-To: <500198@nixpkgs.nixlore.dev>
References: <500198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500198#issuecomment-4075090556
X-GitHub-Login: x10an14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for me, broken. See my config here: https://git.sr.ht/~x10an14/nix-parts-conf/tree/main/item/modules/github-copilot-cli.nix

More metadata:
```
$ NIXPKGS_ALLOW_UNFREE=1 nix shell --impure nixpkgs#github-copilot-cli --command copilot
warning: Nix search path entry '+' does not exist, ignoring
warning: Nix search path entry '$NIX_PATH}' does not exist, ignoring
error: unknown option '--no-warnings'

Try 'copilot --help' for more information.

$ nix registry list | grep nixpkgs
user   flake:nixpkgs path:/nix/store/v5nyx5lg2m4glxzx0xp0r5ywx1b3n5rr-source?lastModified=1773389992&narHash=sha256-wLdaFm1T0uzQya3eG/5%2BLPbmyB92jE/AnMtVY6re818%3D&rev=c06b4ae3d6599a672a6210b7021d699c351eebda
global flake:nixpkgs github:NixOS/nixpkgs/nixpkgs-unstable

$  nix shell nixpkgs#nix-info --command nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-60-generic, Ubuntu, 24.04.4 LTS (Noble Numbat), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.4`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/v5nyx5lg2m4glxzx0xp0r5ywx1b3n5rr-source`
```
