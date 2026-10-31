From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agdaPackages.standard-library: 2.3 -> 2.4
Date: Sat, 31 Oct 2026 01:02:29 +0000
Message-ID: <532580.c6536890340@nixpkgs.nixlore.dev>
In-Reply-To: <532580@nixpkgs.nixlore.dev>
References: <532580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532580#issuecomment-6536890340
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 532580 --eval local`
Commit: [`dfedf3b10b7307beff6ea30b99745bd1ca2d815e`](https://github.com/NixOS/nixpkgs/commit/dfedf3b10b7307beff6ea30b99745bd1ca2d815e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfedf3b10b7307beff6ea30b99745bd1ca2d815e..pull/532580/head))
Merge: [`ececc977811cbcaadb58639d1f7d4a42421c503c`](https://github.com/NixOS/nixpkgs/commit/ececc977811cbcaadb58639d1f7d4a42421c503c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41149278779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6j03414l9zdcvpybm6rna9rd4mjrj3yz-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/0yjm1n2nzfb92bsk65cwr9wp4lgampwc-generics-1.0.1 \
  /nix/store/r7dr7phhlrmdws3blbyrzlfljdlkaf0h-agda-categories-0.3.0 \
  /nix/store/8ksvlbw86flfkw46wknj451lwnp8klib-functional-linear-algebra-0.5.0 \
  /nix/store/6cv2nczi1was58xg63rc96d43r02w76y-standard-library-2.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rcg52vzj7y35vb6xcdlyhf41pcjy537b-functional-linear-algebra-0.5.0 \
  /nix/store/nhbncq0jzxmzrikziwjcvqai5dr4pfil-standard-library-2.4 \
  /nix/store/fnn7zpanjgw3xj70bbvc0360f955vid2-generics-1.0.1 \
  /nix/store/k62h9lrbbv83v61pychi8z46g94ahkpm-agda-categories-0.3.0 \
  /nix/store/nydqakhym0pgxrdmqgbachl831b6lm1y-agdarsec-0.5.0-unstable-2025-08-05
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9hlq3j4k9kpjz4q980mdpgydw7aqfb8-agda-categories-0.3.0 \
  /nix/store/1n3x332cwh77r0ddska7j06ysn1jlbc9-agdarsec-0.5.0-unstable-2025-08-05 \
  /nix/store/ys2awqdlhna830dqbij68bgbxzqbs89f-functional-linear-algebra-0.5.0 \
  /nix/store/rc93f16cy2kiczkp4bari5aa6rbaw8zz-standard-library-2.4 \
  /nix/store/8jiqqzin28vll0p38fmfaj65a4dfvib9-generics-1.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- agdaPackages.agda-categories
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.functional-linear-algebra
- agdaPackages.agdarsec

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- agdaPackages.agda-categories
- agdaPackages.generics
- agdaPackages.standard-library
- agdaPackages.agdarsec
- agdaPackages.functional-linear-algebra

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- agdaPackages.agda-categories
- agdaPackages.agdarsec
- agdaPackages.functional-linear-algebra
- agdaPackages.generics
- agdaPackages.standard-library
