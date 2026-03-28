From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bum: init at 2.3
Date: Sat, 28 Mar 2026 07:48:37 +0000
Message-ID: <504310.c4147555156@nixpkgs.nixlore.dev>
In-Reply-To: <504310@nixpkgs.nixlore.dev>
References: <504310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504310#issuecomment-4147555156
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504310`
Commit: [`57c9b8fc4f0993628306134be24af28f4d7f2072`](https://github.com/NixOS/nixpkgs/commit/57c9b8fc4f0993628306134be24af28f4d7f2072) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57c9b8fc4f0993628306134be24af28f4d7f2072..pull/504310/head))
Merge: [`4bcbc98876b3915cc36a5127a4843d4a1a2cd180`](https://github.com/NixOS/nixpkgs/commit/4bcbc98876b3915cc36a5127a4843d4a1a2cd180)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/23680573093

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504310-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r58p0jlnl0fl2m1x0gigyx1ipqz6w8vs-bum-2.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504310-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gam7qxix31875cy3r6pc1mznrpxcd5k1-bum-2.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504310-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6h884bi260dlm6pjp9sp5cjczirxyxic-bum-2.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504310-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/471v70zrvx6wrc2rkciibbkk7x48dbib-bum-2.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bum

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bum

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bum

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bum
