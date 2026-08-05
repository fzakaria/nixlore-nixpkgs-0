From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxv: 0.7.0 -> 0.7.1
Date: Wed, 05 Aug 2026 00:27:41 +0000
Message-ID: <549272.c5186112356@nixpkgs.nixlore.dev>
In-Reply-To: <549272@nixpkgs.nixlore.dev>
References: <549272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549272#issuecomment-5186112356
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549272`
Commit: [`140db3ae2c818657b6df487babe2c10338b40659`](https://github.com/NixOS/nixpkgs/commit/140db3ae2c818657b6df487babe2c10338b40659) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/140db3ae2c818657b6df487babe2c10338b40659..pull/549272/head))
Merge: [`056ca0ec27b8db9ee8fc2a4292f2ca0888a7bdee`](https://github.com/NixOS/nixpkgs/commit/056ca0ec27b8db9ee8fc2a4292f2ca0888a7bdee)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/30962633824/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i6wrbz3h57gy8brlqnlwyvlv6j11lslc-nxv-0.7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iks4ij4m2cgyq57amcr0hs90sdjsj5ql-nxv-0.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6r5qb4i9sk76iz764hd9yngnqglawh2-nxv-0.7.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- nxv

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- nxv

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- nxv
