From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-root: 0.16.0 -> 1.0.1
Date: Fri, 23 Oct 2026 03:52:22 +0000
Message-ID: <558192.c6356953290@nixpkgs.nixlore.dev>
In-Reply-To: <558192@nixpkgs.nixlore.dev>
References: <558192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558192#issuecomment-6356953290
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558192`
Commit: [`e3e8fa22b97216b0d131cb79e148d080fde71acf`](https://github.com/NixOS/nixpkgs/commit/e3e8fa22b97216b0d131cb79e148d080fde71acf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3e8fa22b97216b0d131cb79e148d080fde71acf..pull/558192/head))
Merge: [`5623e02ed272338d5ad4687d743abfaabda10c44`](https://github.com/NixOS/nixpkgs/commit/5623e02ed272338d5ad4687d743abfaabda10c44)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39896617033/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6wz6jf88av4mlr6k519hh4s80wdd5cds-u-root-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wcrwfar6l720ap5r5gd9kajw6ldc7w1k-u-root-1.0.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- u-root-cmds

  :white_check_mark: 1 package built:

- u-root

---
### `aarch64-linux`

  :x: 1 package failed to build:

- u-root-cmds

  :white_check_mark: 1 package built:

- u-root

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
