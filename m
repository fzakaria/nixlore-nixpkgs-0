From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: 3.13.13 -> 3.15.27
Date: Fri, 30 Oct 2026 06:49:31 +0000
Message-ID: <580251.c6516792042@nixpkgs.nixlore.dev>
In-Reply-To: <580251@nixpkgs.nixlore.dev>
References: <580251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580251#issuecomment-6516792042
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580251`
Commit: [`5799e45b1054817908bd63272279dfc5db7cb99c`](https://github.com/NixOS/nixpkgs/commit/5799e45b1054817908bd63272279dfc5db7cb99c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5799e45b1054817908bd63272279dfc5db7cb99c..pull/580251/head))
Merge: [`1d105341a7ba5e5c849ac63881c4baf3b616c729`](https://github.com/NixOS/nixpkgs/commit/1d105341a7ba5e5c849ac63881c4baf3b616c729)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41015942008/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2rh8xf3b3qw3yklkd6sbr2fdp9qkffz9-trealla-3.14.17
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2vrxmfskk4q4s9hlwscipvjxrqcvi6b-trealla-3.14.17
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0qx95rg1qs6vf0ng74yfdlbd2vhz8335-trealla-3.14.17
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- trealla

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- trealla

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- trealla
