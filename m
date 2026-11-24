From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cwcwidth: 0.1.12 -> 0.1.13
Date: Tue, 24 Nov 2026 04:27:21 +0000
Message-ID: <592382.c7122035205@nixpkgs.nixlore.dev>
In-Reply-To: <592382@nixpkgs.nixlore.dev>
References: <592382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592382#issuecomment-7122035205
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592382`
Commit: [`98ac8128dded76cf052fbe0d87e15ef70ae0eda6`](https://github.com/NixOS/nixpkgs/commit/98ac8128dded76cf052fbe0d87e15ef70ae0eda6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98ac8128dded76cf052fbe0d87e15ef70ae0eda6..pull/592382/head))
Merge: [`4447db61ded08a60a91c49a6e307b127b3758833`](https://github.com/NixOS/nixpkgs/commit/4447db61ded08a60a91c49a6e307b127b3758833)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45325460286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2k1arbs6n6cpx44rbpn86k0dh3yv57jp-python3.14-cwcwidth-0.1.13-dist \
  /nix/store/v0la5p2lvh6lrci31r7rb4ibr006q0nq-python3.13-cwcwidth-0.1.13-dist \
  /nix/store/nwq50dj6m5ms39k959m9s2xad1cpdpil-python3.13-curtsies-0.4.3-dist \
  /nix/store/4rk2zcnnwpp818kg6vibcv1s5mrc7jpq-python3.13-cwcwidth-0.1.13 \
  /nix/store/5zdpinhngnk01gnywbkm21vpjny91xgx-python3.13-bpython-0.26-dist \
  /nix/store/ynpr4am3i5z3q8lixf79w60mspxfjnav-python3.14-cwcwidth-0.1.13 \
  /nix/store/ndsiw2gqb2605iwrrs9if1prpv3hfaxa-python3.14-curtsies-0.4.3-dist \
  /nix/store/p3bjc6mgb9x2q40f1qyidn657bdvfhcq-python3.13-curtsies-0.4.3 \
  /nix/store/dyf4zscsray7lby49053620h678mfgdi-python3.14-bpython-0.26 \
  /nix/store/4vz8fiaa7pb8dxywl5iqx4mqp5yjcf4v-python3.14-curtsies-0.4.3 \
  /nix/store/r4wxgmhjqdw1g7l2b99kjwy84vc7s2b7-python3.13-bpython-0.26 \
  /nix/store/7ayrxmsaqrh8lydmvl1fq4m7mrc3llix-python3.14-bpython-0.26-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b0hfp0jvgznjp3s2lckd31mi7gz3jmaw-python3.14-bpython-0.26-dist \
  /nix/store/ih9lz51sdsi4gwiz4k7f0bs4cqc5y2dx-python3.14-cwcwidth-0.1.13 \
  /nix/store/57yrywq23415wj41qjai550jypnlra5p-python3.13-bpython-0.26-dist \
  /nix/store/hpm8aqg3zhbp5r6pi9cac1f6974b5bk2-python3.13-cwcwidth-0.1.13-dist \
  /nix/store/3znrxw3khmynn6i2skadq6xn31bwa77l-python3.13-curtsies-0.4.3 \
  /nix/store/dgxcmxkxq6wrm6s23hfgad9y765k3f0k-python3.13-cwcwidth-0.1.13 \
  /nix/store/fbp9g38gvvvqx36d3phyz81cpqij3sl6-python3.14-bpython-0.26 \
  /nix/store/vb4san14dk98pq0hn2g9a1iyyz52rhz5-python3.14-curtsies-0.4.3-dist \
  /nix/store/ww0zhaxqja6dmmhp9iqwjazy012x7109-python3.14-cwcwidth-0.1.13-dist \
  /nix/store/79z6sf6pgg9p9qhppx5z9yjd5zir8zdz-python3.13-bpython-0.26 \
  /nix/store/1f9i1kyjdgis14l0b8fmr3hddrhxand7-python3.13-curtsies-0.4.3-dist \
  /nix/store/shiazdp4gb8xfa2zyksizws473lhaysp-python3.14-curtsies-0.4.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/civk0qbvyzl3j478m16z8krhwnmqb1m9-python3.13-cwcwidth-0.1.13-dist \
  /nix/store/jc59qwra3ampr8gdcq56z6bim4dsdhzq-python3.14-cwcwidth-0.1.13-dist \
  /nix/store/rzxwgk3c52p6ycl1hsy1flrsyb18af4b-python3.13-cwcwidth-0.1.13 \
  /nix/store/ihdkwz1hk3mnj17hmyhbvccnjw1xrwmm-python3.14-cwcwidth-0.1.13
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.cwcwidth
- python313Packages.curtsies
- python314Packages.curtsies
- python314Packages.cwcwidth
- python314Packages.bpython
- python313Packages.bpython

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.cwcwidth
- python313Packages.curtsies
- python314Packages.curtsies
- python314Packages.cwcwidth
- python314Packages.bpython
- python313Packages.bpython

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.cwcwidth
- python314Packages.cwcwidth
