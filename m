From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] weechat: 4.10.4 -> 4.10.5
Date: Fri, 27 Nov 2026 15:11:43 +0000
Message-ID: <594098.c7221749198@nixpkgs.nixlore.dev>
In-Reply-To: <594098@nixpkgs.nixlore.dev>
References: <594098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594098#issuecomment-7221749198
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594098 --tests`
Commit: [`fb8f1d1868dd692e9f97da6307bff9eae6038a02`](https://github.com/NixOS/nixpkgs/commit/fb8f1d1868dd692e9f97da6307bff9eae6038a02) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb8f1d1868dd692e9f97da6307bff9eae6038a02..pull/594098/head))
Merge: [`d00af116abfc87392980a0c734255a56a476f1fb`](https://github.com/NixOS/nixpkgs/commit/d00af116abfc87392980a0c734255a56a476f1fb)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/46019081351/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/izb1i3w580x39zfm7zk550hg5bjd1c67-weechat-4.10.5-tcl \
  /nix/store/6icf1xzsy93cbb83pfpdhrw2xc1nfrhs-weechat-4.10.5-ruby \
  /nix/store/mgp7qfr2pcp4mgqshrm56f6agxwdlyc6-weechat-4.10.5 \
  /nix/store/bq9lkjhyyrq3flh200j2isilxy1dpl2n-weechat-4.10.5-perl \
  /nix/store/ghg53lxpaakv9qpgjb7rlnjznllxh516-weechat-4.10.5-lua \
  /nix/store/racaaw9jxzkra3jlqwvx6c3zk5f1q3fh-weechat-4.10.5-php \
  /nix/store/qrpq6hvffhzybzs1ac6sz41jggp76x1w-weechat-matrix-rs-test-load \
  /nix/store/kv3as3yxq1q14nxvsg3aq82zqrynjwnn-weechat-4.10.5-man \
  /nix/store/lajsby8iysiwnyxbcj9768drhf0msvrm-weechat-bin-env-4.10.5 \
  /nix/store/4ab29k60cmpdxwhk4x4m3vvrvf0nxj9l-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/by7dpqcjfxvdqfsrcbp5izm0l704i9a8-weechat-4.10.5-guile \
  /nix/store/165lgsicgbn8zp811phr15czp60sn5j9-weechat-4.10.5-python
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/igwf04fpx36g1d07irljm8kgiby1xb48-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/m3zc8sb56a34bw6walv62f2mal6pijj2-weechat-4.10.5-man \
  /nix/store/wkg3i564vjg5rph10d8dpvk6i68ypdpq-weechat-4.10.5 \
  /nix/store/72hcv0fp2xl70c6s654lwzxr149jilga-weechat-4.10.5-perl \
  /nix/store/3ja51qyh1ibviflh7lkfkm881bljia5q-weechat-4.10.5-python \
  /nix/store/lnxagbjqljbhh3ifmmbvbifzg18bakca-weechat-4.10.5-tcl \
  /nix/store/j7z24ix2vvmpsfpl6a39hgrjg1hxwvf2-weechat-4.10.5-lua \
  /nix/store/y2xpf936hmcjl8q5hc32i1akkal344hj-weechat-bin-env-4.10.5 \
  /nix/store/hkn3lp3mb0h669vsw71bjwh0hd1in3nf-weechat-4.10.5-ruby \
  /nix/store/dfvdq58w2c5rd1iwiw7zb4fvad1qvlcp-weechat-4.10.5-guile \
  /nix/store/jc4wk5gaisf9k5x7a442cj3zm3can42q-weechat-matrix-rs-test-load \
  /nix/store/mhm5d0drwwydlhiznkhhl5v0qp1wl02c-weechat-4.10.5-php
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/aivgrivwwww5zapq3wicwaydg4mkq1j6-weechat-bin-env-4.10.5 \
  /nix/store/fbrqm47zn58p0hbm9s0f4jyq1wgzw8x2-weechat-4.10.5-perl \
  /nix/store/9imvvir387mcqzivxp71cwwv7pn2j24g-weechat-4.10.5-guile \
  /nix/store/j95hi1j75qg35p2m3skhppr1lg1m2qcg-weechat-4.10.5-man \
  /nix/store/31qi330lkdhpdv3nl8vrv6mnxxh55mi3-weechat-4.10.5-tcl \
  /nix/store/fn664lpkpzg6x3ppjlxvrs310cw6z512-weechat-matrix-rs-0-unstable-2026-07-16 \
  /nix/store/ncqa38jbbsla160avs6g89415pv9cx7a-weechat-4.10.5-python \
  /nix/store/50z3f7fizfb7xl41p4vghk0xxylny9q5-weechat-4.10.5-ruby \
  /nix/store/55sgadaxr2yj72z43dnrjw1hfw78vqb9-weechat-matrix-rs-test-load \
  /nix/store/g02dci4faibg53m70a15vh59ifya57ir-weechat-4.10.5 \
  /nix/store/h8j5jhk29xn0g62fyw88qckjkmwv8abm-weechat-4.10.5-lua
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `aarch64-linux`
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-unwrapped
- weechat-matrix-rs

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 test built:

- weechat-matrix-rs.tests.load-plugin
:white_check_mark: 3 packages built:

- weechat
- weechat-matrix-rs
- weechat-unwrapped
