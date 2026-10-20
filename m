From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ghome-foyer-api: 1.2.3 -> 3.1.0
Date: Tue, 20 Oct 2026 01:57:47 +0000
Message-ID: <575199.c6281534419@nixpkgs.nixlore.dev>
In-Reply-To: <575199@nixpkgs.nixlore.dev>
References: <575199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575199#issuecomment-6281534419
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575199`
Commit: [`cf682477eae7986d180d87bc353eac6582340cec`](https://github.com/NixOS/nixpkgs/commit/cf682477eae7986d180d87bc353eac6582340cec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf682477eae7986d180d87bc353eac6582340cec..pull/575199/head))
Merge: [`4055c5b0dcae9da33f0969311e39f4c3c19ed6ec`](https://github.com/NixOS/nixpkgs/commit/4055c5b0dcae9da33f0969311e39f4c3c19ed6ec)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39355402471/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n07b0y4v9dhvsvha4m3nxi34c2hdmiwr-python3.14-ghome-foyer-api-2.0.0-dist \
  /nix/store/0b079h8whxndr9rwfrkybi41q6r0ribg-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/8wjqiplr8as84mi5hf42g9r6wsyq8vs3-python3.13-ghome-foyer-api-2.0.0-dist \
  /nix/store/zsydy48r005syjs6v0zdkcr5jy1rwgki-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/b5na1555278ppfblac7fzhhzq48shqzw-python3.13-ghome-foyer-api-2.0.0 \
  /nix/store/7vza7mfrdygmpz99lvnq55cvqhww404a-python3.14-ghome-foyer-api-2.0.0 \
  /nix/store/bs8y3aixangvl39j4mhqsgzcbqwnqqkz-python3.13-glocaltokens-0.7.6 \
  /nix/store/smvlq4h27n56vpdb0dn0nnsfd47kbaqf-python3.14-glocaltokens-0.7.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5iv0ixxxvi9y0y0s76vhk4wrvhaa6ijc-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/pmail5kncad42v9z4c9wvpvp209wd9ki-python3.13-glocaltokens-0.7.6 \
  /nix/store/9s58r84lr11p3fwvl8m1jgc80236lxwg-python3.14-ghome-foyer-api-2.0.0 \
  /nix/store/ax6gbxa2npg2i03wxwy9x8hh7h5qh67c-python3.13-ghome-foyer-api-2.0.0 \
  /nix/store/ygjbb6s5h60qhdkc3d9iql3xzij0h7cf-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/abxaszqxw9hqqvxhbgyq7dws8hs1a5vq-python3.14-glocaltokens-0.7.6 \
  /nix/store/6wm9zmcxa1plgczzqv22ah32f19g2f3q-python3.13-ghome-foyer-api-2.0.0-dist \
  /nix/store/jahmplmqzspgja502hjagclwd1cnbsjn-python3.14-ghome-foyer-api-2.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8vc1gy32rh9s4xyv3r2fqap4mzj7dn3x-python3.14-ghome-foyer-api-2.0.0 \
  /nix/store/3qbhnjfczh1qc4j241gckvmqg5csix1y-python3.13-glocaltokens-0.7.6 \
  /nix/store/sifzgjid1lmdbmdszrg6m34v9pa956qj-python3.13-glocaltokens-0.7.6-dist \
  /nix/store/yv1g43llyvgfp24lxl9q6yag1nm4wmml-python3.14-glocaltokens-0.7.6-dist \
  /nix/store/zmj58xhmwlgn69yixwxbwsd0ylqzvril-python3.13-ghome-foyer-api-2.0.0-dist \
  /nix/store/bdacdl7w0k5f05dnxy2r2krfnijp2vgy-python3.14-ghome-foyer-api-2.0.0-dist \
  /nix/store/2m4wk3ag7x8qqmw07avw8g5p6s0v2v6f-python3.13-ghome-foyer-api-2.0.0 \
  /nix/store/fb2a1l96xjzr1kijwmk2f0wg3cavj0xl-python3.14-glocaltokens-0.7.6
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ghome-foyer-api
- python314Packages.ghome-foyer-api
- python313Packages.glocaltokens
- python314Packages.glocaltokens

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.ghome-foyer-api
- python313Packages.ghome-foyer-api
- python314Packages.glocaltokens
- python313Packages.glocaltokens

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.ghome-foyer-api
- python313Packages.glocaltokens
- python314Packages.ghome-foyer-api
- python314Packages.glocaltokens
