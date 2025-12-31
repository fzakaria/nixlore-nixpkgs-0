From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gurk-rs: fix NIX_LDFLAGS type error, cleanup
Date: Wed, 31 Dec 2025 04:53:36 +0000
Message-ID: <475478.c3701443654@nixpkgs.nixlore.dev>
In-Reply-To: <475478@nixpkgs.nixlore.dev>
References: <475478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475478#issuecomment-3701443654
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475478`
Commit: [`fab5e4da07f6c759a87ebe2e50b2c48e27a9f5f8`](https://github.com/NixOS/nixpkgs/commit/fab5e4da07f6c759a87ebe2e50b2c48e27a9f5f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fab5e4da07f6c759a87ebe2e50b2c48e27a9f5f8..pull/475478/head))
Merge: [`178e4ae42b59563d750f05a7725a25ef8fd4019c`](https://github.com/NixOS/nixpkgs/commit/178e4ae42b59563d750f05a7725a25ef8fd4019c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20611973246

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475478-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7rxipd0w9wg28s2xpi710qvphl0wjfp-gurk-rs-0.6.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475478-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fivm7jy20ki2gk2x550m1wwplfllr0vz-gurk-rs-0.6.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475478-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/547glyxrsgcwacbs4gfqv1dgizp8bmry-gurk-rs-0.6.4
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475478-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p0glhkj25j9plgxhczjmzyxwxqv1ragf-gurk-rs-0.6.4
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
