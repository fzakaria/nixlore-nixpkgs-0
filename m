From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount-black: 1.0.5 -> 1.0.6
Date: Fri, 23 Oct 2026 02:18:15 +0000
Message-ID: <559518.c6355805716@nixpkgs.nixlore.dev>
In-Reply-To: <559518@nixpkgs.nixlore.dev>
References: <559518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559518#issuecomment-6355805716
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559518`
Commit: [`b20e26e2c8ab9248b040bf9b5148e16b2e53be7f`](https://github.com/NixOS/nixpkgs/commit/b20e26e2c8ab9248b040bf9b5148e16b2e53be7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b20e26e2c8ab9248b040bf9b5148e16b2e53be7f..pull/559518/head))
Merge: [`c15dbbc2758efb9c72590d92bf16a64707a8a644`](https://github.com/NixOS/nixpkgs/commit/c15dbbc2758efb9c72590d92bf16a64707a8a644)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888315036/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/97sclalhb6smi7wnh2qh0n01by0wi1k3-python3.14-beancount-black-1.0.6-dist \
  /nix/store/2b2aylnsnfabya76rfvs7dcvgwpc09dq-python3.13-beanhub-import-1.3.0-dist \
  /nix/store/dv4s9hgr85bi3h42618ppglppmns7cfk-python3.14-beanhub-import-1.3.0 \
  /nix/store/6ri75lf0cy3pmmkr22mz98bn8fpva4n3-python3.14-beancount-black-1.0.6 \
  /nix/store/29n4gdydi8wgz5kvq2w6cf6fcxdimxz8-python3.13-beancount-black-1.0.6 \
  /nix/store/hcgmvwq4mvjx41dhi1pfi0rn4rc39pgp-python3.14-beanhub-import-1.3.0-dist \
  /nix/store/3m1f5pdaxvlqb1m33g8h0gh7iw4fif5s-python3.13-beancount-black-1.0.6-dist \
  /nix/store/7ba45nj43ff8iiaan5xzn99mhchrv82b-python3.13-beanhub-import-1.3.0 \
  /nix/store/d6kmdrr3afrv3mrl344mxlic6vsh16s3-python3.14-beancount-black-1.0.6 \
  /nix/store/14lav2ilysrmhjjknmfi7s4gc6m0q36y-python3.14-beancount-black-1.0.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2ixzggsrjl5v5n48mvrc87zl6hvd83f-python3.13-beanhub-import-1.3.0 \
  /nix/store/vzrcl96s6zj8jxgib9bys603rapin7dy-python3.14-beanhub-import-1.3.0-dist \
  /nix/store/afhs1q1hh8cd10l4wf6m1b19g195vk1k-python3.14-beancount-black-1.0.6 \
  /nix/store/rjaj4srz0wwncgvx3rwzil3l2irh305a-python3.14-beancount-black-1.0.6 \
  /nix/store/y5naxl94934sdj5n19fk1b22nzagprzm-python3.14-beanhub-import-1.3.0 \
  /nix/store/ynflf0v8x3lsj1al7gq7pm6wlpnwiqzs-python3.13-beanhub-import-1.3.0-dist \
  /nix/store/gxbmg8y4wi86lj9ikbn64bbrvg2xx8ws-python3.14-beancount-black-1.0.6-dist \
  /nix/store/d123yrfmzv0bb6bx99f8z2zds68n1491-python3.13-beancount-black-1.0.6-dist \
  /nix/store/43qkicbp1kvbppccmv1vny9kjk9n21f4-python3.13-beancount-black-1.0.6 \
  /nix/store/h6yybaq87mypbldv4cxfg5wgrmg7bw3y-python3.14-beancount-black-1.0.6-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vj0wkxi9fwnb0nn9ga5mp6agmsrlfzax-python3.14-beancount-black-1.0.6 \
  /nix/store/yywrh778iib665mz1w08zm8a98kws5ry-python3.14-beanhub-import-1.3.0-dist \
  /nix/store/4hqh1kf5q5gmn33sp5j47ldj3yignjda-python3.14-beanhub-import-1.3.0 \
  /nix/store/ir7s1gl41l4lb8wzm9625s8f84ljh4al-python3.13-beancount-black-1.0.6-dist \
  /nix/store/9b7fypsjqkyal127sc7aw4f84qr1ccyf-python3.13-beanhub-import-1.3.0 \
  /nix/store/gn27ik0798jhcc2ibjanw5zb34ljn6a6-python3.13-beancount-black-1.0.6 \
  /nix/store/vgrs9j51zsq0r7kc8knvfjk3v3mkqwg1-python3.14-beancount-black-1.0.6 \
  /nix/store/4j5r92k41kx23zcfcxihknbwsfqhj9ig-python3.13-beanhub-import-1.3.0-dist \
  /nix/store/jq8icsh9xjvq3zqq6rwf7y0r9ld6b7r4-python3.14-beancount-black-1.0.6-dist \
  /nix/store/0w7d3hb7dcvkn19f6l2l2zcn4sqylwwv-python3.14-beancount-black-1.0.6-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.beanhub-cli
- beanhub-cli
- python314Packages.beanhub-cli

  :white_check_mark: 5 packages built:

- beancount-black
- python313Packages.beancount-black
- python313Packages.beanhub-import
- python314Packages.beancount-black
- python314Packages.beanhub-import

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.beanhub-cli
- python314Packages.beanhub-cli
- beanhub-cli

  :white_check_mark: 5 packages built:

- beancount-black
- python313Packages.beancount-black
- python313Packages.beanhub-import
- python314Packages.beancount-black
- python314Packages.beanhub-import

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- beanhub-cli
- python313Packages.beanhub-cli
- python314Packages.beanhub-cli

  :white_check_mark: 5 packages built:

- beancount-black
- python313Packages.beancount-black
- python313Packages.beanhub-import
- python314Packages.beancount-black
- python314Packages.beanhub-import
