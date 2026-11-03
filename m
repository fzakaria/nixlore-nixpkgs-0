From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] devcontainer: 0.89.0 -> 0.90.0
Date: Tue, 03 Nov 2026 06:39:35 +0000
Message-ID: <582114.c6597199037@nixpkgs.nixlore.dev>
In-Reply-To: <582114@nixpkgs.nixlore.dev>
References: <582114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582114#issuecomment-6597199037
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582114`
Commit: [`7c37581a646141e819ef090544ee97f4797894c4`](https://github.com/NixOS/nixpkgs/commit/7c37581a646141e819ef090544ee97f4797894c4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c37581a646141e819ef090544ee97f4797894c4..pull/582114/head))
Merge: [`58572d7ad94f88e15f99f8fbbdbf8f46132b33a0`](https://github.com/NixOS/nixpkgs/commit/58572d7ad94f88e15f99f8fbbdbf8f46132b33a0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41590087984/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/29r4rvrhsm7z0w04il60ybprmb32x3v1-devcontainer-0.90.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5q2s0bwj7skwjzgvbflb1n3pp7rpmb01-devcontainer-0.90.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6r4v21z390l5z4mc80qsjcmsnr11hjcw-devcontainer-0.90.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- devcontainer

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- devcontainer

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- devcontainer
