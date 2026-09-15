From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.7.0 -> 0.9.0
Date: Tue, 15 Sep 2026 03:41:40 +0000
Message-ID: <563322.c5674388322@nixpkgs.nixlore.dev>
In-Reply-To: <563322@nixpkgs.nixlore.dev>
References: <563322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563322#issuecomment-5674388322
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`07e0eb6`](https://github.com/Defelo/nixpkgs-review-gha/commit/07e0eb6c90413a67075ba425b609066fb7c5cc55))

Command: `nixpkgs-review pr 563322`
Commit: [`d086b16165539ef7a8917848f1a4b3bf0b2abe0d`](https://github.com/NixOS/nixpkgs/commit/d086b16165539ef7a8917848f1a4b3bf0b2abe0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d086b16165539ef7a8917848f1a4b3bf0b2abe0d..pull/563322/head))
Merge: [`832a33d6d59877982226f10cc76afa481d445659`](https://github.com/NixOS/nixpkgs/commit/832a33d6d59877982226f10cc76afa481d445659)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/34925272832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5g0d9m5gmhv6lb8xpjybg1lm4c040j65-treemd-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11qh38as0ikdnjzvjrgjjmbknn9gy3km-treemd-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xiqaf8r09srpln6yzyri2i5qg1rh9dym-treemd-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
