From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-translate: 3.27.0 -> 3.28.0
Date: Tue, 03 Nov 2026 13:24:08 +0000
Message-ID: <571408.c6604996269@nixpkgs.nixlore.dev>
In-Reply-To: <571408@nixpkgs.nixlore.dev>
References: <571408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571408#issuecomment-6604996269
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571408`
Commit: [`2b2d1055066cfe37ee02cb9e061d71582af405fe`](https://github.com/NixOS/nixpkgs/commit/2b2d1055066cfe37ee02cb9e061d71582af405fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b2d1055066cfe37ee02cb9e061d71582af405fe..pull/571408/head))
Merge: [`6df26e125fb571d04802ef0e51b98168c2a6ac18`](https://github.com/NixOS/nixpkgs/commit/6df26e125fb571d04802ef0e51b98168c2a6ac18)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41637008381/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2cajr8pb360r56vsdq86mz3dm2rpaa9-python3.13-google-cloud-translate-3.28.0 \
  /nix/store/s5abjmfy1w7dfqd7r6m78h31c4lj5z26-python3.14-wagtail-localize-1.14.5 \
  /nix/store/93gn6zd9yi8qvmddrrdx52np4i812m2l-weblate-2026.9.1 \
  /nix/store/m94r6g7d08l7fff35rmsr6k4m1cmcgz0-python3.13-wagtail-localize-1.14.5-dist \
  /nix/store/fr8x030vg96g2p3abwgcwb0spbqzzc9m-python3.14-google-cloud-translate-3.28.0 \
  /nix/store/kh4wgxrm2bfcd2rsp4w384kpwz7764wk-weblate-2026.9.1-dist \
  /nix/store/p8m3b14ky3pzq1814nx41m15hyirgf4q-python3.14-google-cloud-translate-3.28.0-dist \
  /nix/store/kp71z5lc82yss1k4f0c4zd26frbln7rr-python3.13-wagtail-localize-1.14.5 \
  /nix/store/3857sly2aphw1kj5zk1kcck55rjydikp-weblate-2026.9.1-static \
  /nix/store/8zaq2g267fjgybbxdcafshjcklpmrmm4-python3.14-wagtail-localize-1.14.5-dist \
  /nix/store/3lw00m6zgmkjgrpfj69b1zg9grqvhmda-python3.13-google-cloud-translate-3.28.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hhrzzvn1p3y79c40yxzbygxmv21wb4a3-python3.13-wagtail-localize-1.14.5-dist \
  /nix/store/b3s5k2hhi7drpdym9a7fsv2nsdzn181f-python3.13-google-cloud-translate-3.28.0 \
  /nix/store/xwhy27k4rbmck26rjcd3m0ixhfmfy9y0-python3.14-wagtail-localize-1.14.5 \
  /nix/store/hp5kla6h42aqw8kan4bsb4bj8fbgjlg9-python3.14-wagtail-localize-1.14.5-dist \
  /nix/store/gswgg31j8dhmza5ivpvczz8vnxxqi7lp-weblate-2026.9.1-static \
  /nix/store/qkd9fhrgin7pjqdf0cj0pgwkf9ywk50l-weblate-2026.9.1-dist \
  /nix/store/kpwza3h0pkcsasj8kf4iis03iilvmh6a-weblate-2026.9.1 \
  /nix/store/gjksiwckh14jxpyhn4fd1rvrpj5a6lli-python3.14-google-cloud-translate-3.28.0 \
  /nix/store/mjsszlgiqhkrvqn5rp428fjg5949cbgl-python3.14-google-cloud-translate-3.28.0-dist \
  /nix/store/s7647640bkwd7g692kpkhlq4armw89lc-python3.13-wagtail-localize-1.14.5 \
  /nix/store/0j1ahd92p5dhvhbx74zal8ncb1w06n4b-python3.13-google-cloud-translate-3.28.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0di4ls0cv9zkj7aslc328aixnla8701n-python3.13-wagtail-localize-1.14.5 \
  /nix/store/ikk5fi0q7vi7g69rgfprc4k3lxzrfrw2-python3.13-google-cloud-translate-3.28.0-dist \
  /nix/store/cr3ns1vpm718lpqwx7amhf1d60mx3mm2-python3.14-google-cloud-translate-3.28.0-dist \
  /nix/store/6kjy44mgwzcammk5qp9wyi11z7i6i7yh-python3.14-wagtail-localize-1.14.5 \
  /nix/store/n2hqfnzgk7v82dznacns5va2znzwfkqn-python3.14-google-cloud-translate-3.28.0 \
  /nix/store/kkhsc9jca46gp1dsjz1ky21b22aaf7b3-python3.13-wagtail-localize-1.14.5-dist \
  /nix/store/na0s4678sncsxq0f6r2nxxx5l5qxkc0c-python3.13-google-cloud-translate-3.28.0 \
  /nix/store/zazqfmv6s8l7ikxcq6rjrfbyywy42kz5-python3.14-wagtail-localize-1.14.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.google-cloud-translate
- python313Packages.google-cloud-translate
- python313Packages.wagtail-localize
- python314Packages.wagtail-localize
- weblate

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.google-cloud-translate
- python314Packages.google-cloud-translate
- python314Packages.wagtail-localize
- python313Packages.wagtail-localize
- weblate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.google-cloud-translate
- python313Packages.wagtail-localize
- python314Packages.google-cloud-translate
- python314Packages.wagtail-localize
