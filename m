From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.psd-tools: 1.12.2 -> 1.27.0
Date: Fri, 30 Oct 2026 14:46:51 +0000
Message-ID: <575293.c6525589264@nixpkgs.nixlore.dev>
In-Reply-To: <575293@nixpkgs.nixlore.dev>
References: <575293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575293#issuecomment-6525589264
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575293`
Commit: [`1eddaae62e27888e88b696938935290b633a7dea`](https://github.com/NixOS/nixpkgs/commit/1eddaae62e27888e88b696938935290b633a7dea) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1eddaae62e27888e88b696938935290b633a7dea..pull/575293/head))
Merge: [`8cdfcfb54772abeefc4bd42895203fcc2526f9b4`](https://github.com/NixOS/nixpkgs/commit/8cdfcfb54772abeefc4bd42895203fcc2526f9b4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41073277438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5whfagz5i4aybd68sdsds8py8lgnw1rr-python3.13-psd-tools-1.26.0-dist \
  /nix/store/h7jaiknl4bdcgpcx5jrka49gg61v6fv9-python3.13-psd-tools-1.26.0 \
  /nix/store/xd8lrh70fb947dkfhqs5zig90z5fgxbr-python3.14-psd-tools-1.26.0-dist \
  /nix/store/zxc5ksbmjrj7wsr5zbcdx7qj44s99d7l-python3.14-psd-tools-1.26.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p8qafpqa4ga0l70lnzl40xilxfb2kmgq-python3.14-psd-tools-1.26.0-dist \
  /nix/store/1ihplk0cfrkipgwnfknq3ivzll1blqrh-python3.14-psd-tools-1.26.0 \
  /nix/store/ikbdc9zzw4pb5w0g10s4s8ba1ybkvg0g-python3.13-psd-tools-1.26.0-dist \
  /nix/store/xf2gvpy1fahjvcpy7s7diynd447vjnd2-python3.13-psd-tools-1.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg52irp409wk49bfvrkvafz5dx92pfb3-python3.14-psd-tools-1.26.0-dist \
  /nix/store/4n7fm1aqwlbv3ipffzadjr0pyz6vs7zp-python3.14-psd-tools-1.26.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.psd-tools
- python313Packages.psd-tools

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.psd-tools
- python313Packages.psd-tools

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.psd-tools

  :white_check_mark: 1 package built:

- python314Packages.psd-tools
