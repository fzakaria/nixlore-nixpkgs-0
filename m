From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyvisa: 1.16.1 -> 1.16.2
Date: Sat, 31 Oct 2026 15:09:52 +0000
Message-ID: <472208.c6545181249@nixpkgs.nixlore.dev>
In-Reply-To: <472208@nixpkgs.nixlore.dev>
References: <472208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472208#issuecomment-6545181249
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 472208 --eval local`
Commit: [`c28e773dfd50b1230f1154aa5d7513e786c455f6`](https://github.com/NixOS/nixpkgs/commit/c28e773dfd50b1230f1154aa5d7513e786c455f6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c28e773dfd50b1230f1154aa5d7513e786c455f6..pull/472208/head))
Merge: [`75979680537343ab26e5fe5bfd3676464d736d36`](https://github.com/NixOS/nixpkgs/commit/75979680537343ab26e5fe5bfd3676464d736d36)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41207356324/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z16r5qh4s28nw4gm40ga8nfkgqzcsh7b-python3.13-pyvisa-1.16.2-dist \
  /nix/store/8x0fcwlns1yspimn8mqb7bp77yn89sxv-python3.14-pyvisa-1.16.2-dist \
  /nix/store/7k2pdvs2bx5gmsaz79krx3a14xp4kx9r-python3.13-pyvisa-sim-0.7.1-dist \
  /nix/store/y5vfsjar1v20pqc2n1yawzp4i1gvs21g-python3.13-pyvisa-sim-0.7.1 \
  /nix/store/dkji66a1l0r5a4ph8q8kw24hjij964yj-python3.14-pyvisa-py-0.8.1-dist \
  /nix/store/4qc429v8m746fhlhxpavvnbgz9i2nmgs-python3.14-pyvisa-sim-0.7.1-dist \
  /nix/store/rhwk1kfckxyw7pgsskbc9ya6nzyins5h-python3.13-pyvisa-py-0.8.1 \
  /nix/store/disbx4wxnd99d31vzyi16p3dfzgx8is6-python3.13-pyvisa-1.16.2 \
  /nix/store/xbh2aqqkdfblpqakarfpa9h78mc8ydkz-python3.14-pyvisa-1.16.2 \
  /nix/store/zbixcwcfngkvrji0cph1bawxwp7jcl23-python3.13-pyvisa-py-0.8.1-dist \
  /nix/store/sbq0z3cyrx47ajxnz0ss68v80krxvcd5-python3.14-pyvisa-sim-0.7.1 \
  /nix/store/8bkkiczk8wdp1j159nwpw3xrmhwy4pwb-python3.14-pyvisa-py-0.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rfdliazw5bgcicjnw9sbp8w9djjxijw0-python3.13-pyvisa-py-0.8.1-dist \
  /nix/store/jmc090788vw7633gxzjr9f9rq87g21w2-python3.14-pyvisa-py-0.8.1 \
  /nix/store/day86rcjfzqxynriqygqdngvhb11i2z3-python3.13-pyvisa-1.16.2-dist \
  /nix/store/gvawpqqdsb1jjx3lcrnfzka8d8dnssl0-python3.13-pyvisa-1.16.2 \
  /nix/store/3kh56fi58b77wq660hbfha6zp5p6qhq3-python3.13-pyvisa-sim-0.7.1 \
  /nix/store/045sdjf1q0ywh4k7dhazc6gjlmamazf7-python3.14-pyvisa-sim-0.7.1 \
  /nix/store/0hcjfcfkzk7yv90696b45ny2jrjcjwrl-python3.14-pyvisa-sim-0.7.1-dist \
  /nix/store/hida6k9fymqw1i6ld7hxj4b3p3jldjhd-python3.13-pyvisa-sim-0.7.1-dist \
  /nix/store/jfrd6pz7fpfaycfx3lmx4k6xw81ydjyj-python3.14-pyvisa-1.16.2-dist \
  /nix/store/1rxc3i9rpsc63i4xvbb7wla51i4f326c-python3.13-pyvisa-py-0.8.1 \
  /nix/store/aqyynv1pyga8j8yl2x6yi08d4lb9wfc7-python3.14-pyvisa-py-0.8.1-dist \
  /nix/store/2p4mn09wkggxbnc52vbccrykmlgd7z6a-python3.14-pyvisa-1.16.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q6ngb7sg5gk83znn5d2d77x8l6slryjn-python3.14-pyvisa-sim-0.7.1 \
  /nix/store/pyy45vp8cnw0097lq5bygvwnbcbk28qm-python3.14-pyvisa-py-0.8.1-dist \
  /nix/store/700kznyrzz56va6757vx2l77wzidbmbj-python3.13-pyvisa-py-0.8.1-dist \
  /nix/store/rdhm7i74pp9dz39p4bam3acmv2rrpk0s-python3.13-pyvisa-sim-0.7.1-dist \
  /nix/store/dhy8slhsyw95d5a5zw37w361ywc8ijf4-python3.13-pyvisa-py-0.8.1 \
  /nix/store/vk11k3kwab8clwwc6ap3ikfvra4y1gs7-python3.13-pyvisa-1.16.2-dist \
  /nix/store/20apcsxck539q06phgpi8qjl85r337jz-python3.13-pyvisa-sim-0.7.1 \
  /nix/store/8qzb8hlm8q51p00azi20xa2wgyyy5jr2-python3.14-pyvisa-sim-0.7.1-dist \
  /nix/store/72i8lhmj7c4b0dkh8q573hxi1ydg35s4-python3.13-pyvisa-1.16.2 \
  /nix/store/f5hfkz3hfsff48n4dcdhy90mqywjcx3k-python3.14-pyvisa-1.16.2-dist \
  /nix/store/3hzrdcccp91zdzy9x65wlh6hnzsxnpyn-python3.14-pyvisa-py-0.8.1 \
  /nix/store/y2wqk55y4k8lq8flvx11a5wzxaa7nh86-python3.14-pyvisa-1.16.2
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.dmt-core
- python313Packages.scikit-rf
- python314Packages.dmt-core
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.scikit-rf
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers

  :white_check_mark: 6 packages built:

- python313Packages.pyvisa
- python313Packages.pyvisa-py
- python313Packages.pyvisa-sim
- python314Packages.pyvisa
- python314Packages.pyvisa-py
- python314Packages.pyvisa-sim

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.dmt-core
- python313Packages.scikit-rf
- python314Packages.dmt-core
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python314Packages.scikit-rf
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers

  :white_check_mark: 6 packages built:

- python313Packages.pyvisa
- python313Packages.pyvisa-py
- python313Packages.pyvisa-sim
- python314Packages.pyvisa
- python314Packages.pyvisa-py
- python314Packages.pyvisa-sim

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python313Packages.dmt-core
- python313Packages.qcodes
- python313Packages.qcodes-contrib-drivers
- python313Packages.scikit-rf
- python314Packages.dmt-core
- python314Packages.qcodes
- python314Packages.qcodes-contrib-drivers
- python314Packages.scikit-rf

  :white_check_mark: 6 packages built:

- python313Packages.pyvisa
- python313Packages.pyvisa-py
- python313Packages.pyvisa-sim
- python314Packages.pyvisa
- python314Packages.pyvisa-py
- python314Packages.pyvisa-sim
