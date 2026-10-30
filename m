From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] panache: 3.16.0 -> 3.17.2
Date: Fri, 30 Oct 2026 05:41:08 +0000
Message-ID: <580706.c6515886506@nixpkgs.nixlore.dev>
In-Reply-To: <580706@nixpkgs.nixlore.dev>
References: <580706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580706#issuecomment-6515886506
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580706`
Commit: [`e63d2678d0336a2e9e0de0e10e56bee73e0d954b`](https://github.com/NixOS/nixpkgs/commit/e63d2678d0336a2e9e0de0e10e56bee73e0d954b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e63d2678d0336a2e9e0de0e10e56bee73e0d954b..pull/580706/head))
Merge: [`966127de3a615559d1914fbd2a093385827f294b`](https://github.com/NixOS/nixpkgs/commit/966127de3a615559d1914fbd2a093385827f294b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007170339/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0y1paim86p5yw02gbiiagzyv371z8nv-panache-3.17.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m0jq1010msp59iv6sg99a4vccjhs0d5l-panache-3.17.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7isklgk7yrdn156svqc2c4r1za1bhs1c-panache-3.17.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- panache

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- panache

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- panache
