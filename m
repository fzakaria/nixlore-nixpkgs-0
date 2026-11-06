From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libastyle: 3.6.20 -> 3.6.21
Date: Fri, 06 Nov 2026 04:17:21 +0000
Message-ID: <582943.c6676744815@nixpkgs.nixlore.dev>
In-Reply-To: <582943@nixpkgs.nixlore.dev>
References: <582943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582943#issuecomment-6676744815
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 582943`
Commit: [`edde72ef93f21fcd9193509b1e045c06d55552c3`](https://github.com/NixOS/nixpkgs/commit/edde72ef93f21fcd9193509b1e045c06d55552c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/edde72ef93f21fcd9193509b1e045c06d55552c3..pull/582943/head))
Merge: [`914cb682528f15f7321ed62b453096d60a516a3b`](https://github.com/NixOS/nixpkgs/commit/914cb682528f15f7321ed62b453096d60a516a3b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42157269808/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zbkm3ivs87c66wrrkl8qpmyrm9c66f7p-kdevelop-26.08.3-debug \
  /nix/store/6cshv72lnjqpjifs5ayl7jhn6p6sjdm4-kdev-php-26.08.3-debug \
  /nix/store/c5jbgvvsbff4mm12j17nfgln92zyydrn-kdev-python-26.08.3-devtools \
  /nix/store/3kkhhagf5882cjczlkq8q7913sgipn1i-astyle-3.6.21 \
  /nix/store/a7wgs5hxq04yzmcrrj922fjb2qlby3l9-kdev-python-26.08.3-dev \
  /nix/store/dakwvf09rwj4vnji09qh60ggymkkynpp-kdevelop-26.08.3-devtools \
  /nix/store/hymsxf30f30ji63ikbg3lm8ihjxzq49g-kdevelop-26.08.3 \
  /nix/store/04v01hraklhdk0f2axl1g2cxl63xpiyf-kdev-python-26.08.3 \
  /nix/store/di8dpvgcgyp97yqcxzpc4wgr2vk885pk-astyle-3.6.21 \
  /nix/store/v7c99xk0biiydwqx8h5z5rpj5kwfjngc-kdev-python-26.08.3-debug \
  /nix/store/vzpb5xhixz5sksah1dfzij51d9i9zazg-kdev-php-26.08.3 \
  /nix/store/ccwnd75lpmqpj1qh4aq21icmjgfmibgm-kdev-php-26.08.3-devtools \
  /nix/store/yzp7gyj64lvq3vwvx05h4snjifxfph4m-kdevelop-26.08.3-dev \
  /nix/store/w5wxslwz7b607k1cn7nl69wrwa6vyxb3-kdev-php-26.08.3-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8dpladx6nikw0jwmv6nf6g5qafzwd2h0-kdev-python-26.08.3 \
  /nix/store/qk6li8f0dhnw2513z731jcmnm96gm8br-kdev-php-26.08.3-debug \
  /nix/store/7fhignajn1v1f4fswkm4d3r3c67yddcl-kdev-python-26.08.3-devtools \
  /nix/store/gpn4x2x13pqh3ajbjclf3svx0vd4xhpx-kdev-php-26.08.3 \
  /nix/store/s2xmfy7c137s21xl8ma9bmigbnc7jv6f-astyle-3.6.21 \
  /nix/store/ns7ap344z2242x1zhn66bwid9x59sf14-kdevelop-26.08.3-devtools \
  /nix/store/sj21kclr7xaw3a1pw0pd6ngiycakm52x-kdev-php-26.08.3-devtools \
  /nix/store/0kgm948pxxh4g4zbqidmzm9lqi3kgy3z-kdev-python-26.08.3-dev \
  /nix/store/0c0bzwpzffjglrqmj3lw04p6dxy0x61b-astyle-3.6.21 \
  /nix/store/g04349g9620rmvcd1i25nngjsbh569ik-kdev-python-26.08.3-debug \
  /nix/store/1miqw5c1c6qhlhbifk4wyfnfy7m6hxwd-kdev-php-26.08.3-dev \
  /nix/store/2b6z9hmmxjlwl6s863v1wp6plnphfvhz-kdevelop-26.08.3-debug \
  /nix/store/bh7jnj68hwbcmsxqdk4j93pxw87q6qx4-kdevelop-26.08.3-dev \
  /nix/store/hrqs0dk3bgf19q84rnyv52miw8zl99rm-kdevelop-26.08.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s81c6m7x6icy9gpzc56m1h69k2drmnri-astyle-3.6.21 \
  /nix/store/14qa0cchq7pldqga8wqz44vf0r5jsjig-astyle-3.6.21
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
