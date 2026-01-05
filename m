From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: 0.6.4 -> 0.8.0
Date: Mon, 05 Jan 2026 06:41:35 +0000
Message-ID: <474301.c3709133496@nixpkgs.nixlore.dev>
In-Reply-To: <474301@nixpkgs.nixlore.dev>
References: <474301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474301#issuecomment-3709133496
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474301`
Commit: [`65814c1acc066cf971893fcf1a3c4bc3d1a40247`](https://github.com/NixOS/nixpkgs/commit/65814c1acc066cf971893fcf1a3c4bc3d1a40247) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/65814c1acc066cf971893fcf1a3c4bc3d1a40247..pull/474301/head))
Merge: [`5d9513f4584c14105c27215b02f1f6183aaa37d9`](https://github.com/NixOS/nixpkgs/commit/5d9513f4584c14105c27215b02f1f6183aaa37d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20706687769

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474301-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yhz6mc9bn0fgzp8aangf2mzi22xjawch-gurk-rs-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474301-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/009x8844qnkvirzfzqlm844xhfwz0n10-gurk-rs-0.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474301-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rdlr3r9jycwv1cqfjfwmsqinzg5m6vcy-gurk-rs-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474301-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1ldqshywi81s2aypx8m8ky98jvlkbm2h-gurk-rs-0.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gurk-rs

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gurk-rs

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gurk-rs
