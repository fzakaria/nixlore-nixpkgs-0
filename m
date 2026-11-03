From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpPackages.php-cs-fixer: 3.95.1 -> 3.95.30
Date: Tue, 03 Nov 2026 06:57:28 +0000
Message-ID: <582078.c6597455228@nixpkgs.nixlore.dev>
In-Reply-To: <582078@nixpkgs.nixlore.dev>
References: <582078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582078#issuecomment-6597455228
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582078`
Commit: [`7bb7a6c141e7810c27058091f591c9ddc55cb41e`](https://github.com/NixOS/nixpkgs/commit/7bb7a6c141e7810c27058091f591c9ddc55cb41e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7bb7a6c141e7810c27058091f591c9ddc55cb41e..pull/582078/head))
Merge: [`d4eb079106a00a0155e70b5105cabcbe4aced9f2`](https://github.com/NixOS/nixpkgs/commit/d4eb079106a00a0155e70b5105cabcbe4aced9f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590974818/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/336w6rhlff86n160ihjzqj75qdq1b1d6-php-cs-fixer-3.95.27 \
  /nix/store/6hqbpl5dbfxksp2vifzacfhaxf09dbrs-php-cs-fixer-3.95.27 \
  /nix/store/38ryfd7hf4d26m0s1kdfaik65s768n9w-php-cs-fixer-3.95.27
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vkg7xigh2sr6jjfrd6pc86q4cxvd0sk7-php-cs-fixer-3.95.27 \
  /nix/store/bijifjsrkfbvaavl8ckrn6jzbwrjh5cq-php-cs-fixer-3.95.27 \
  /nix/store/9aw007aa0pazy1w5pz22wsdw4q258ls8-php-cs-fixer-3.95.27
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3xni8ljgcdrzy7adfx68hy68kykx0shf-php-cs-fixer-3.95.27 \
  /nix/store/avilan17s4xhn23rs1bz4jhiyk18c9hm-php-cs-fixer-3.95.27 \
  /nix/store/mgma0dxgs3wkl2dvjl6h33bqd02n030l-php-cs-fixer-3.95.27
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- php83Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php84Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- php86Packages.php-cs-fixer

---
### `aarch64-linux`

  :x: 1 package failed to build:

- php83Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- php86Packages.php-cs-fixer
- php84Packages.php-cs-fixer

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- php83Packages.php-cs-fixer

  :white_check_mark: 3 packages built:

- php84Packages.php-cs-fixer
- phpPackages.php-cs-fixer (php85Packages.php-cs-fixer)
- php86Packages.php-cs-fixer
