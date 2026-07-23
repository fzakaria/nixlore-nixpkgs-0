From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Thu, 23 Jul 2026 06:56:18 +0000
Message-ID: <504588.c5055395524@nixpkgs.nixlore.dev>
In-Reply-To: <504588@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#issuecomment-5055395524
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 504588`
Commit: [`c929ad77b83c9659d9d5c29374373dfb31ecaef2`](https://github.com/NixOS/nixpkgs/commit/c929ad77b83c9659d9d5c29374373dfb31ecaef2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c929ad77b83c9659d9d5c29374373dfb31ecaef2..pull/504588/head))
Merge: [`a1d7da6c311c0f0491db4c9db2d2af46e229f8d9`](https://github.com/NixOS/nixpkgs/commit/a1d7da6c311c0f0491db4c9db2d2af46e229f8d9)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/29985098810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r1cjj76fgdkrc8b6x7vy4dszx5d8daf3-kasane-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d9bkm27wsvv431j1wd7343l239pmg31l-kasane-0.6.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zz7pw38nyqkbfz2pyd22i3sg7266m9p6-kasane-0.6.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- kasane

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- kasane

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- kasane
