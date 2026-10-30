From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.unidata-blocks: 0.0.28 -> 18.0.0
Date: Fri, 30 Oct 2026 07:23:18 +0000
Message-ID: <580238.c6517298325@nixpkgs.nixlore.dev>
In-Reply-To: <580238@nixpkgs.nixlore.dev>
References: <580238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580238#issuecomment-6517298325
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580238`
Commit: [`86c2002c16789055c6f6d9cdb9e75bfa900714ab`](https://github.com/NixOS/nixpkgs/commit/86c2002c16789055c6f6d9cdb9e75bfa900714ab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86c2002c16789055c6f6d9cdb9e75bfa900714ab..pull/580238/head))
Merge: [`333b6d373d61225114063ef51fa173f9a7bb7c4e`](https://github.com/NixOS/nixpkgs/commit/333b6d373d61225114063ef51fa173f9a7bb7c4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41016381894/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y7z5wa92x6j288x61v3mx1yf8xcdk0wx-python3.14-pixel-font-knife-0.0.25 \
  /nix/store/2g0i9m5y41fq8kc2piirwa1dfscjzlmk-python3.14-unidata-blocks-18.0.0-dist \
  /nix/store/kdghix9vlc2f7hqsfk8hl4cxsk1ijxis-python3.13-unidata-blocks-18.0.0-dist \
  /nix/store/digna80f8sa6i77kn1qghx6cxyrdjfk7-python3.14-unidata-blocks-18.0.0 \
  /nix/store/lygrm3xhpmfwas2s5kd5320wv2fw51y6-python3.13-pixel-font-knife-0.0.25 \
  /nix/store/jwr46q47krsgpnwdharnbd50w466mvzr-python3.13-unidata-blocks-18.0.0 \
  /nix/store/6ickky0xw4d3r7ggwb7xq2w853vlvv84-python3.13-pixel-font-knife-0.0.25-dist \
  /nix/store/8pb4yd036ml3l6nwh9m4mphqfiyj1h1w-ark-pixel-font-2025.08.24 \
  /nix/store/g3aanfv4i8jp47jcijnav4j5s32xhm7x-python3.14-pixel-font-knife-0.0.25-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4yfrnh3321wlvhj9mi5qzzrajib3a0y9-python3.13-unidata-blocks-18.0.0-dist \
  /nix/store/w5s94zfks9ayyqapvvxmrj527sg4hcz0-python3.14-pixel-font-knife-0.0.25 \
  /nix/store/dislh6f2w937kny06fw67y1kjb8axg08-python3.14-unidata-blocks-18.0.0 \
  /nix/store/g5k0fj4zdcqql0cdq67i9cpkf7swdi8a-ark-pixel-font-2025.08.24 \
  /nix/store/94kc6q26fcbq6y9d76lhmdsypkzd4mn9-python3.13-pixel-font-knife-0.0.25 \
  /nix/store/751y8cqi1clm1hgxpvi6r5phv4b5p3h6-python3.13-pixel-font-knife-0.0.25-dist \
  /nix/store/2fps7q1w62m1yg01pczw18scn16adkrc-python3.14-unidata-blocks-18.0.0-dist \
  /nix/store/2f03rmwqj936lfbib0jpayayf7bzxvgi-python3.13-unidata-blocks-18.0.0 \
  /nix/store/4qal21yav573a09wj40ckr7p9s0pp3dz-python3.14-pixel-font-knife-0.0.25-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zf0q073cvhk420rx1kksbay2cm7ymzqx-python3.14-unidata-blocks-18.0.0-dist \
  /nix/store/2ky21blnd56g72in0856l0jb2c8s75wm-python3.13-unidata-blocks-18.0.0 \
  /nix/store/cx6pa2prspb0mhr7fiiasdfp8icpww1m-python3.14-unidata-blocks-18.0.0 \
  /nix/store/p1254cjrp5phjgfn6mdhsql463snvmyn-ark-pixel-font-2025.08.24 \
  /nix/store/qgrx516v1fqwv9m5zydc2jwgnd30pi2g-python3.14-pixel-font-knife-0.0.25-dist \
  /nix/store/p2sd1f5v3mab884adzgz9sg0yd79p15v-python3.13-unidata-blocks-18.0.0-dist \
  /nix/store/i4rkwz9l5nbissmmmjc9xnhhqzfpsdn9-python3.14-pixel-font-knife-0.0.25 \
  /nix/store/bmfbcpc75s8w7hzdzpl2v6lvwnp61s9y-python3.13-pixel-font-knife-0.0.25-dist \
  /nix/store/64i02gvrsp1rf11vywqhiqlnr4y6qzhp-python3.13-pixel-font-knife-0.0.25
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.unidata-blocks
- python314Packages.pixel-font-knife
- python314Packages.unidata-blocks
- python313Packages.pixel-font-knife
- ark-pixel-font

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pixel-font-knife
- python314Packages.pixel-font-knife
- python314Packages.unidata-blocks
- python313Packages.unidata-blocks
- ark-pixel-font

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- ark-pixel-font
- python313Packages.pixel-font-knife
- python313Packages.unidata-blocks
- python314Packages.pixel-font-knife
- python314Packages.unidata-blocks
