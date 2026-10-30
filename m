From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.starlark: 0.5.0 -> 0.6.0
Date: Fri, 30 Oct 2026 21:59:54 +0000
Message-ID: <544023.c6534400495@nixpkgs.nixlore.dev>
In-Reply-To: <544023@nixpkgs.nixlore.dev>
References: <544023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544023#issuecomment-6534400495
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 544023 --eval local`
Commit: [`8cbe06fa8fdb387bb54054721209786bb450919e`](https://github.com/NixOS/nixpkgs/commit/8cbe06fa8fdb387bb54054721209786bb450919e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8cbe06fa8fdb387bb54054721209786bb450919e..pull/544023/head))
Merge: [`86b864ccf601bbba46b75ef9b71250c47875c23a`](https://github.com/NixOS/nixpkgs/commit/86b864ccf601bbba46b75ef9b71250c47875c23a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41132526855/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y14k2nf00815xf27nhj8bzldwyzm570x-python3.13-starlark-0.6.0-dist \
  /nix/store/c17wi7q5zrk6wz72fg353s9bmx5z2fyl-python3.14-starlark-0.6.0 \
  /nix/store/ncg5d0q333i1vq9jxzb3mqsw9kpgn41y-python3.14-starlark-0.6.0-dist \
  /nix/store/dj2mhb2fdrywxq6amwz7kxcpafvcja71-python3.13-starlark-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ja3q9zh43shcqfx746ffgb6630ykwxvq-python3.14-starlark-0.6.0 \
  /nix/store/qd1am1qhnp53dd71fiv3f9zgsfwygcml-python3.13-starlark-0.6.0 \
  /nix/store/6v7pgh4nrg38fj7qs7saxxg33gz6zh6f-python3.13-starlark-0.6.0-dist \
  /nix/store/mxckgwwp4x4n6yq2pk1q3q3w06ghidvy-python3.14-starlark-0.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yszsafp7a6lm1dmv9xmj3ffar4if4pma-python3.13-starlark-0.6.0 \
  /nix/store/2dxhq8i6gf3qhddz7jjnv9fjah466d3p-python3.14-starlark-0.6.0 \
  /nix/store/y0kjv1dbng10clndvsnj0ghhcv2xmh7l-python3.14-starlark-0.6.0-dist \
  /nix/store/hkx7mcplsj0czq0wh000x431pi6aiwrh-python3.13-starlark-0.6.0-dist
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.writers.data.yaml

  :x: 8 packages failed to build:

- dashy-ui
- python313Packages.remarshal
- python314Packages.remarshal
- remarshal
- nezha
- fosrl-pangolin
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

  :white_check_mark: 2 packages built:

- python313Packages.starlark
- python314Packages.starlark

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.writers.data.yaml

  :x: 8 packages failed to build:

- dashy-ui
- nezha
- python313Packages.remarshal
- python314Packages.remarshal
- remarshal
- fosrl-pangolin
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

  :white_check_mark: 2 packages built:

- python314Packages.starlark
- python313Packages.starlark

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 1 package blacklisted:

- tests.writers.data.yaml

  :x: 7 packages failed to build:

- dashy-ui
- nezha
- python313Packages.remarshal
- python314Packages.remarshal
- remarshal
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests

  :white_check_mark: 2 packages built:

- python313Packages.starlark
- python314Packages.starlark
