From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flat-remix-icon-theme: 20240201 -> 20250709
Date: Fri, 23 Oct 2026 12:54:17 +0000
Message-ID: <550375.c6365349292@nixpkgs.nixlore.dev>
In-Reply-To: <550375@nixpkgs.nixlore.dev>
References: <550375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550375#issuecomment-6365349292
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550375`
Commit: [`1923cdbf892f90cadcc76db4b4338b39d053c541`](https://github.com/NixOS/nixpkgs/commit/1923cdbf892f90cadcc76db4b4338b39d053c541) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1923cdbf892f90cadcc76db4b4338b39d053c541..pull/550375/head))
Merge: [`365892d00bd0fd4dcef2bd72813933c790d0132e`](https://github.com/NixOS/nixpkgs/commit/365892d00bd0fd4dcef2bd72813933c790d0132e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39956113693/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vsn683650y20y5mipxkb5c1x5fzn5nz8-flat-remix-icon-theme-20250709
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kw9cc6vpjj5wjknx6cyywlpqiq0br24n-flat-remix-icon-theme-20250709
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- flat-remix-icon-theme

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit

  :white_check_mark: 1 package built:

- flat-remix-icon-theme

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- tests.config-nix-unit
