From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyaxencoapi: 1.0.7 -> 2.0.1
Date: Sat, 31 Oct 2026 05:08:40 +0000
Message-ID: <517775.c6539389758@nixpkgs.nixlore.dev>
In-Reply-To: <517775@nixpkgs.nixlore.dev>
References: <517775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517775#issuecomment-6539389758
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 517775`
Commit: [`be52b8e115db7ea6e2e406844f7e299be288df1b`](https://github.com/NixOS/nixpkgs/commit/be52b8e115db7ea6e2e406844f7e299be288df1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be52b8e115db7ea6e2e406844f7e299be288df1b..pull/517775/head))
Merge: [`f423e2b8f575050f922d2a703c536f9fabbd38e9`](https://github.com/NixOS/nixpkgs/commit/f423e2b8f575050f922d2a703c536f9fabbd38e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41170625179/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p5m44yavc47qjw7a65yi3sifj4z62vjs-python3.14-pyaxencoapi-2.0.1 \
  /nix/store/wd79qhk4b3fj256knqvvxzh86wyxac36-python3.14-pyaxencoapi-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lydi4abbvy24rkhw27k0g2fdcssbcf8b-python3.14-pyaxencoapi-2.0.1 \
  /nix/store/vsz8nk0kxwla5s2ygl5nszz15xlk8fya-python3.14-pyaxencoapi-2.0.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyaxencoapi
- tests.home-assistant-components.myneomitis

  :white_check_mark: 1 package built:

- python314Packages.pyaxencoapi

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pyaxencoapi
- tests.home-assistant-components.myneomitis

  :white_check_mark: 1 package built:

- python314Packages.pyaxencoapi

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pyaxencoapi
- python314Packages.pyaxencoapi
