From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libastyle: 3.6.21 -> 3.6.24
Date: Mon, 16 Nov 2026 23:48:47 +0000
Message-ID: <588804.c6932937959@nixpkgs.nixlore.dev>
In-Reply-To: <588804@nixpkgs.nixlore.dev>
References: <588804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588804#issuecomment-6932937959
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588804`
Commit: [`b163ba472045a6233e4233871c1b4f0acb6e327d`](https://github.com/NixOS/nixpkgs/commit/b163ba472045a6233e4233871c1b4f0acb6e327d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b163ba472045a6233e4233871c1b4f0acb6e327d..pull/588804/head))
Merge: [`77bf83b5b9728d11e0a2bf5eb161d067100fac74`](https://github.com/NixOS/nixpkgs/commit/77bf83b5b9728d11e0a2bf5eb161d067100fac74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43977846089/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0rc7ws4w06yg0py1ij1r6xmsvdh0wd8v-kdevelop-26.08.3-debug \
  /nix/store/8200y7wsib0idmbral093kcf40k9jq79-kdev-php-26.08.3-debug \
  /nix/store/26jvqzxq8q8nw0y36brvs9f63bhw7spr-kdev-python-26.08.3-devtools \
  /nix/store/5rxfii8maka4x6ds7mm2csff8gml5h42-astyle-3.6.24 \
  /nix/store/lp6s0pvghd7qk9lvkya1gj3vf1wpmaqf-kdev-python-26.08.3-dev \
  /nix/store/yfavhqzkmh7mja68xw3li7i41qnsy87a-kdevelop-26.08.3-devtools \
  /nix/store/73q4qd4m6wij2hgsi93qpj0a8795pa7c-kdevelop-26.08.3 \
  /nix/store/sfscx8v828rxkaiijpkzwbmc29zmimbk-kdev-python-26.08.3 \
  /nix/store/6b4db0v2zw77wdpxfwfbg02nxffyasqx-astyle-3.6.24 \
  /nix/store/sknhbsc98m64nhfirmv594sx32hb9vn5-kdev-python-26.08.3-debug \
  /nix/store/agqxigvcgh0h9cd7h09z4c902wxnb0jc-kdev-php-26.08.3 \
  /nix/store/fc44pdnxdsmrsha6h2i72ci9wj9abm21-kdev-php-26.08.3-devtools \
  /nix/store/7wzyfnvh29418nf3gvs3p3pwpfwlw52r-kdevelop-26.08.3-dev \
  /nix/store/3jg1j1lxlrfa5xr8k11ldhq7w09nfbk3-kdev-php-26.08.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6axsd35ivx0dpxrf33jl87djb949j6ja-kdevelop-26.08.3-devtools \
  /nix/store/j9avgiprybsy1valwhg9ff9zdyjx27d2-kdevelop-26.08.3 \
  /nix/store/0li0knrwk0j20smgh1wzmpz0nwi3npp9-kdevelop-26.08.3-debug \
  /nix/store/4mdxf5icydxdc42jm1hm2hczbidicf22-kdev-python-26.08.3-devtools \
  /nix/store/zn9dsbfvvg7didgj052madhln41f5mrj-kdev-php-26.08.3-devtools \
  /nix/store/gbq4w8hdh3yhrhvv88wynf0ah1c9y01s-kdev-php-26.08.3 \
  /nix/store/g6frsv90yb3d2bljm23msh1inhva35pd-kdev-python-26.08.3-dev \
  /nix/store/j145ma006s7nrxym4gbmjjig6kcpl5rs-kdevelop-26.08.3-dev \
  /nix/store/knfnbzrbh106xpkcv866m1a5xhdjk9d1-kdev-python-26.08.3-debug \
  /nix/store/b1j7axl9kgrxv7nw3fr2vw6dm45iqvv1-kdev-php-26.08.3-dev \
  /nix/store/z2cabjf5zc00bm2rrjzx200jl5ggw4ym-kdev-python-26.08.3 \
  /nix/store/hg8gbsb6xpshyrw6nv9l7hvn5iipjhcg-kdev-php-26.08.3-debug \
  /nix/store/1mx7g3kp09qwb7mi1sx0h62ad6cjf3sb-astyle-3.6.24 \
  /nix/store/5a3cwmcn3xy4vzv6vwkcj0ryk73np6jj-astyle-3.6.24
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vg9xzkznyck7dlqpvcmwj42v66wvrffv-astyle-3.6.24 \
  /nix/store/ri0psnm1hwwmj92p19b4wl3vyxj437yj-astyle-3.6.24
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- astyle
- kdePackages.kdevelop
- libastyle
- kdePackages.kdev-php
- kdePackages.kdev-python

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- astyle
- kdePackages.kdevelop
- libastyle
- kdePackages.kdev-python
- kdePackages.kdev-php

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- astyle
- libastyle
