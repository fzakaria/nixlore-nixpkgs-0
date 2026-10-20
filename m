From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: 0.71.0 -> 0.71.1
Date: Tue, 20 Oct 2026 05:57:52 +0000
Message-ID: <574575.c6284466408@nixpkgs.nixlore.dev>
In-Reply-To: <574575@nixpkgs.nixlore.dev>
References: <574575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574575#issuecomment-6284466408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574575`
Commit: [`b361a902b92d7a0b6c00819706698e7717f225d3`](https://github.com/NixOS/nixpkgs/commit/b361a902b92d7a0b6c00819706698e7717f225d3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b361a902b92d7a0b6c00819706698e7717f225d3..pull/574575/head))
Merge: [`15a64b53c5dc99c2d194e8620f4884ce5967638a`](https://github.com/NixOS/nixpkgs/commit/15a64b53c5dc99c2d194e8620f4884ce5967638a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39377064403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vyg7r5si1g5ddysgcx8w0zp01ljdj8jy-conftest-0.71.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9y75mvgqyhapj8im8jkjcaxslvk59zn-conftest-0.71.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/71q8s5mxj9hx7jlzyzn60gpy6qn545c5-conftest-0.71.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- conftest

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- conftest

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- conftest
