From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Sat, 17 Oct 2026 21:45:50 +0000
Message-ID: <495715.c6241689211@nixpkgs.nixlore.dev>
In-Reply-To: <495715@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#issuecomment-6241689211
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 495715 "--skip-package-regex" "libreoffice.*" "--skip-package-regex" "collabora.*" "--skip-package-regex" "convertx|gotenberg|unoconv|paperwork|python3.*Packages.paperwork-.*|lomiri.lomiri-docviewer-app"`
Commit: [`c4782c84f7b19a537fb8cb61a9fda4130f0fe2a1`](https://github.com/NixOS/nixpkgs/commit/c4782c84f7b19a537fb8cb61a9fda4130f0fe2a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4782c84f7b19a537fb8cb61a9fda4130f0fe2a1..pull/495715/head))
Merge: [`856f61943cbc744919e6c2ddfde8b0f782956fd7`](https://github.com/NixOS/nixpkgs/commit/856f61943cbc744919e6c2ddfde8b0f782956fd7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39071969750/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9i357ssvjkr0n0jd4npjq654vqz3s7rm-linja-pi-pu-lukin-0-unstable-2021-10-29 \
  /nix/store/fl0bhvx56j0r1wkgni29j8621xnvfilv-shabnam-fonts-5.0.1 \
  /nix/store/4n6448cqfw4kyp1yj9rayfghjlbpzsw8-league-of-moveable-type \
  /nix/store/2sl2w0w34j5f1d6816fb94b4s1f4vs7w-ubuntu-classic-0.83-6ubuntu2 \
  /nix/store/a5axrbfgfpqp18w8zfcgbva0pcy05r0y-libre-franklin-1.014-doc \
  /nix/store/yydn91wk1z15v09cn5da7yf7908q8cbp-league-spartan-2.220 \
  /nix/store/8nl9h7dky2550y0q9x23rnky2rf1mlyz-khmeros-5.0 \
  /nix/store/qhjz17vxlwh9md8x1lamnyhpd8bkfrl4-league-gothic-1.601 \
  /nix/store/bwk752f829z10w5d0pf0kxyms2pp726i-liberation-sans-narrow-1.07.6 \
  /nix/store/nm4zhw5p221p5l6w094k2r1g57ynpyqx-helvetica-neue-lt-std-2014.08.16 \
  /nix/store/vx46dgjl9k5fhwllb5a07aj1fv8zh2x4-amiri-1.003 \
  /nix/store/5zljprzz5scr313rif8h22blk642cpgk-amiri-1.003-doc \
  /nix/store/w6jwy1qc5wp17m8r7xd57nczcqrzkxlw-liberastika-1.1.5 \
  /nix/store/1bjq5wwq0j7n82d8fs3imgsbl89qjan4-libre-franklin-1.014
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/60vbbkf447l7x3i2ssx00b6k06rafl8g-ubuntu-classic-0.83-6ubuntu2 \
  /nix/store/5cadq8a7cpwhxmm6p0vjban5hlz174cn-amiri-1.003-doc \
  /nix/store/7gl226w0gn9iz7l0dna0fav9ndh8qxhf-liberastika-1.1.5 \
  /nix/store/ysh01sxdz22qgywr4ajcvsp9s6awz309-league-spartan-2.220 \
  /nix/store/0snwgys49fqn37ssx0ngjj2fy2a9hpyf-libre-franklin-1.014-doc \
  /nix/store/wwmxm5k4m9lfyh9l3y7av1zrdk244pxc-helvetica-neue-lt-std-2014.08.16 \
  /nix/store/0sz53jc2mkznazxcq2linbf8y1n1am09-league-of-moveable-type \
  /nix/store/nc9hwrchj3rm3smdp8qnklpg25i0f9hr-shabnam-fonts-5.0.1 \
  /nix/store/z1n0xah8kjm7p7pfp3ybbqf30vmi1jca-libre-franklin-1.014 \
  /nix/store/h2cwmxivxpn6c6ngink9gfj6j3vg5qdb-liberation-sans-narrow-1.07.6 \
  /nix/store/lq1gs1394nhfn5wj82kasisjz88qqn4v-linja-pi-pu-lukin-0-unstable-2021-10-29 \
  /nix/store/v1fnm5xcpcskhjhi11k2f27j9wvgp0lz-league-gothic-1.601 \
  /nix/store/zn2sma965gndjg22xj8sx62fn20mf9fs-amiri-1.003 \
  /nix/store/paq5f1fyh01ak2xchf87aikxk4kzq2p8-khmeros-5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xhar7aaqaj9djg0pjwd1ddll2ks8qkic-liberation-sans-narrow-1.07.6 \
  /nix/store/6asqkvrglnqvxpxybp98hxidh0ymakii-league-gothic-1.601 \
  /nix/store/3wy7nzp8mm964ma3dm1fnrvmm64lx04l-libre-franklin-1.014-doc \
  /nix/store/q8mbgf8862jr3qs85y0y6h2j37r62amm-amiri-1.003-doc \
  /nix/store/zn60v3mw5i9ca1grc2ww3yqm0mrh1nl2-helvetica-neue-lt-std-2014.08.16 \
  /nix/store/b2hf8lp38rymr0y2q5mp6579q0j85dlc-linja-pi-pu-lukin-0-unstable-2021-10-29 \
  /nix/store/yzk3vx5nqinmcz7flqn4qa9x84ckmavg-ubuntu-classic-0.83-6ubuntu2 \
  /nix/store/njjal9821qdxn5mrg46s83r69f0ln4k1-liberastika-1.1.5 \
  /nix/store/60s5ihry03hah57rxjpxkhi120jlvfmr-khmeros-5.0 \
  /nix/store/a24pmvwz62digwhamgkznpgq496xidyn-shabnam-fonts-5.0.1 \
  /nix/store/c1vv6vrnzflsjg3swc8l71n6ycranvnf-league-spartan-2.220 \
  /nix/store/0wgzpnxi50m0y56zzq51yik6h54zjyxp-league-of-moveable-type \
  /nix/store/9zs85wiz9cmj1fjkxhj1bnmz6nz8msdj-libre-franklin-1.014 \
  /nix/store/gmcdc2qx5r77bg0y2mmrm5z77cmzbn8x-amiri-1.003
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- phira-free

  :white_check_mark: 12 packages built:

- khmeros
- league-gothic
- league-of-moveable-type
- league-spartan
- liberastika
- amiri
- libre-franklin
- linja-pi-pu-lukin
- helvetica-neue-lt-std
- shabnam-fonts
- ubuntu-classic
- liberation-sans-narrow

---
### `aarch64-linux`

  :x: 1 package failed to build:

- phira-free

  :white_check_mark: 12 packages built:

- khmeros
- league-gothic
- league-of-moveable-type
- league-spartan
- liberastika
- amiri
- libre-franklin
- linja-pi-pu-lukin
- helvetica-neue-lt-std
- shabnam-fonts
- ubuntu-classic
- liberation-sans-narrow

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- phira-free

  :white_check_mark: 12 packages built:

- amiri
- helvetica-neue-lt-std
- khmeros
- league-gothic
- league-of-moveable-type
- league-spartan
- liberastika
- liberation-sans-narrow
- libre-franklin
- linja-pi-pu-lukin
- shabnam-fonts
- ubuntu-classic
