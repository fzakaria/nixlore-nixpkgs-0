From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnglab: 0.7.2 -> 0.8.0
Date: Mon, 19 Oct 2026 01:38:58 +0000
Message-ID: <575808.c6257822493@nixpkgs.nixlore.dev>
In-Reply-To: <575808@nixpkgs.nixlore.dev>
References: <575808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575808#issuecomment-6257822493
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575808`
Commit: [`2c9d84ce2e4d2eb0243d86a7a97e96b09ab708fe`](https://github.com/NixOS/nixpkgs/commit/2c9d84ce2e4d2eb0243d86a7a97e96b09ab708fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c9d84ce2e4d2eb0243d86a7a97e96b09ab708fe..pull/575808/head))
Merge: [`de6d2bfcb4619bb05deef57914f1a31083024ae1`](https://github.com/NixOS/nixpkgs/commit/de6d2bfcb4619bb05deef57914f1a31083024ae1)

Triggered by @VlaDexa (52157081)
Logs: https://github.com/VlaDexa/nixpkgs-review-gha/actions/runs/39185151169/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/r0fxl531kczi4j31s3al4nzp9bbzl72d-dnglab-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/f00dbr1m3b75bv2h95bm04x446l5sg38-dnglab-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://vladexa.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    vladexa.cachix.org-1:ThmpOQRxh92xt3RMgUA5XOEklLhW1pLQa5lPTREozO4=
  ' \
  /nix/store/a0255vaa1ff0xx3hb88jd9vvii3dkndl-dnglab-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dnglab

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dnglab
