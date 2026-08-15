From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: 0.9.0 -> 0.10.1
Date: Sat, 15 Aug 2026 20:14:03 +0000
Message-ID: <553070.c5304037673@nixpkgs.nixlore.dev>
In-Reply-To: <553070@nixpkgs.nixlore.dev>
References: <553070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553070#issuecomment-5304037673
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 553070`
Commit: [`26a097066464a9c33a0918d02c6c4c88c7dd27f3`](https://github.com/NixOS/nixpkgs/commit/26a097066464a9c33a0918d02c6c4c88c7dd27f3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26a097066464a9c33a0918d02c6c4c88c7dd27f3..pull/553070/head))
Merge: [`cd5fd7c3ec3e92e1c7c2e567729685b2cd274977`](https://github.com/NixOS/nixpkgs/commit/cd5fd7c3ec3e92e1c7c2e567729685b2cd274977)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/31905955875/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1gyxaax9hqjx169h8cgsf1kxmv5cg83-gotip-0.10.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5l2c232klxrchikdhlc561d0dgx7i6wi-gotip-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dw2za2yznd34ld23plh85kd50n3jrlab-gotip-0.10.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gotip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gotip

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- gotip
