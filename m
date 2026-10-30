From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unordered_dense: 4.11.0 -> 5.3.3
Date: Fri, 30 Oct 2026 19:33:13 +0000
Message-ID: <563436.c6531825192@nixpkgs.nixlore.dev>
In-Reply-To: <563436@nixpkgs.nixlore.dev>
References: <563436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563436#issuecomment-6531825192
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563436`
Commit: [`17b48b9ac077a5072e46b7aa8d99cf00405945c3`](https://github.com/NixOS/nixpkgs/commit/17b48b9ac077a5072e46b7aa8d99cf00405945c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17b48b9ac077a5072e46b7aa8d99cf00405945c3..pull/563436/head))
Merge: [`5497513ee79dd1d3056f50f265be227a8937fb03`](https://github.com/NixOS/nixpkgs/commit/5497513ee79dd1d3056f50f265be227a8937fb03)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41110492837/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0r8m5d2vzbkx6pnzal9pcy7yx4hwdqxv-shader-slang-2026.20-debug \
  /nix/store/702zsjhqaljssdlynpb61ly0w9b96iy7-shader-slang-2026.20-dev \
  /nix/store/xwblnf8cll7bfgj1nb3qnjfdpq99fwm2-unordered_dense-5.3.3 \
  /nix/store/bzl6hz7sl1ahmwxpd2nas5amwld1c470-shader-slang-2026.20-doc \
  /nix/store/v1l9rrjyxwdjj7ij4gybh262i5w9jf0y-kitty-0.49.2-shell_integration \
  /nix/store/5hin863n5z4q5g6z1wzs1ghckn6d3s7n-kitty-0.49.2-kitten \
  /nix/store/g3k25cccssgya6bh8gmaq4sg3y36rvyb-kitty-0.49.2-terminfo \
  /nix/store/jhz10ijvy4g8b23c9n49s8cpd05wima7-kitty-0.49.2 \
  /nix/store/c2d0cva99i8y17inx5g87nzkcj55p3s9-shader-slang-2026.20 \
  /nix/store/26fi8df611gf7x0r5dp1bq8kmx69lkgl-eden-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c65v2y4dx4gxy22vvvzf67hg8bj4dj5c-eden-0.2.1 \
  /nix/store/dkxk1x5572dh3aj6v2a1blp7d44h0106-shader-slang-2026.20-doc \
  /nix/store/l4mayby5pkzx2rsfnnrghqm6wy61qm7w-shader-slang-2026.20 \
  /nix/store/mg2r30dv1x1jb3c6mwb4ba414q17pcmd-unordered_dense-5.3.3 \
  /nix/store/m5ndnwjdmgakgimibyb7psh6mk3yysr7-kitty-0.49.2-shell_integration \
  /nix/store/kswakk50rrg0nsk60v2jhvkwfayqdf87-kitty-0.49.2-kitten \
  /nix/store/r5c3hws5vcr0w760656lwg6j1fi7fslq-shader-slang-2026.20-debug \
  /nix/store/bv8irn592klz8qxgd05fpify1vinjzsi-kitty-0.49.2 \
  /nix/store/pgs8gcd4vynr2jy0hizv477yakrzcxzm-shader-slang-2026.20-dev \
  /nix/store/rlxsq40ccd1i68bnqs2ipy90yg9qf4k8-kitty-0.49.2-terminfo
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l7xjrzj2761skpci12vpkkvaazdnpzrs-unordered_dense-5.3.3 \
  /nix/store/13kn33irmxjqrnd8jjh8hmwjwq82wbc9-shader-slang-2026.20 \
  /nix/store/dcxhkd68q7qmvavm3d3dw29d10mnm6hi-shader-slang-2026.20-doc \
  /nix/store/2b7n1m7766hw87jm8hf1rl9ajayx7zns-shader-slang-2026.20-dev
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- shader-slang
- unordered_dense
- kitty
- eden

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- shader-slang
- unordered_dense
- kitty
- eden

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- kitty

  :white_check_mark: 2 packages built:

- shader-slang
- unordered_dense
