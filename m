From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pysodium: 0.7.18 -> 0.7.19
Date: Fri, 30 Oct 2026 05:22:43 +0000
Message-ID: <580641.c6515656306@nixpkgs.nixlore.dev>
In-Reply-To: <580641@nixpkgs.nixlore.dev>
References: <580641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580641#issuecomment-6515656306
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580641`
Commit: [`8d0870c473d6b346d3be52a99cee282f6ee17f03`](https://github.com/NixOS/nixpkgs/commit/8d0870c473d6b346d3be52a99cee282f6ee17f03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8d0870c473d6b346d3be52a99cee282f6ee17f03..pull/580641/head))
Merge: [`66b941ecf13bd336f597636fa016d8fa003ed9a5`](https://github.com/NixOS/nixpkgs/commit/66b941ecf13bd336f597636fa016d8fa003ed9a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41007343318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wvlvfsp96bdarcaqh9ydsb49a8mjssda-python3.13-pysodium-0.7.19-dist \
  /nix/store/3m3kzfrhh25kjsd3f05v9sm7isclqmfs-pwdsphinx-2.0.4 \
  /nix/store/ia1k1rhh2sjvwqbx7vxwva4kbhm2m5bd-python3.14-opaque-1.0.1-dist \
  /nix/store/5k027wq675lafmyxgfdxs6n49p3kfs56-python3.14-opaque-1.0.1 \
  /nix/store/d67r91v3hi7dvj403jgcxn08rb4mbw0w-python3.13-opaque-1.0.1-dist \
  /nix/store/jxqbhxcgwkybj751n160fby7xn17pjs3-python3.13-pysodium-0.7.19 \
  /nix/store/cscc5ys9xd1bs4g1dd2jhghpp34n3san-python3.13-opaque-1.0.1 \
  /nix/store/ffy334z8710wp7yh71qcnmm2y9hh8s8n-pwdsphinx-2.0.4-dist \
  /nix/store/kp89k4m0xmb3acar8sqyblzahk504lnn-python3.13-pyoprf-0.9.4 \
  /nix/store/d1q6q85ql0h71cibmgvzmm0fvwjc2aja-python3.14-pysodium-0.7.19 \
  /nix/store/rilwgwshh6yxmg4gk6r9lkfqyk6db801-python3.14-pysodium-0.7.19-dist \
  /nix/store/i2hkzbr0j355hmsl9q516y4pgcd5s0hc-python3.14-pyoprf-0.9.4 \
  /nix/store/sr72lavg8rx46b5nvia9kmila3lbnl2n-python3.13-pyoprf-0.9.4-dist \
  /nix/store/zvxxdmlcsig053lc8zr8w8xhwzb4j7yx-python3.14-pyoprf-0.9.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ms45q5gcbnmyhma2kalhhypcvjj0lrdz-python3.13-pyoprf-0.9.4 \
  /nix/store/b5bgq50pp1gg5b1hkzj8v6cbxwx00irp-python3.13-pysodium-0.7.19 \
  /nix/store/wk9ml48ivd9x68g3x4qlyk4bndywxjxk-python3.13-pysodium-0.7.19-dist \
  /nix/store/2r80hnl0bc83vhm6knqam1vkdds6a67s-python3.13-opaque-1.0.1 \
  /nix/store/qw3lgi92ldbxqk89vjxzq4flpsw9a4g3-pwdsphinx-2.0.4-dist \
  /nix/store/8cmqmxzmi11h644407zzac63akvr14ac-python3.14-pysodium-0.7.19-dist \
  /nix/store/z01ln5bad2s8s42m90lvi7v4j0kf3jmb-python3.14-pyoprf-0.9.4-dist \
  /nix/store/v3s4vkzb73qrjb8m751szfs3ah5llz2i-python3.14-pyoprf-0.9.4 \
  /nix/store/yk4ya6821ziwa185wggrf0vcr2g35yf9-python3.14-opaque-1.0.1-dist \
  /nix/store/f88k5x77vf55s0w4di6q7lgkybli2yhk-python3.14-pysodium-0.7.19 \
  /nix/store/l9qydh8v4aprzzacjb3gk1pgl0f9z31b-python3.13-pyoprf-0.9.4-dist \
  /nix/store/7wfdmfls30axcn0pqqlj5cwyp4ddy8jc-python3.13-opaque-1.0.1-dist \
  /nix/store/an6k2azhs1d3jqjipcg1va07mrdcw8f6-python3.14-opaque-1.0.1 \
  /nix/store/4m7p166c8d1l0hrsyrdxwmkpd44f48hp-pwdsphinx-2.0.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d57ddpgy0hpb5rsj88lr0gs7gr0k4ii0-python3.14-pyoprf-0.9.4-dist \
  /nix/store/dkc1r2l3r5jbx9v1l8aa1xvgggs0q3b7-python3.14-pysodium-0.7.19 \
  /nix/store/fh4lmkwvczvr3173cwsj9h522jmcsk93-python3.13-opaque-1.0.1-dist \
  /nix/store/xvgcgcg57j2qk561p0c925pcxrjsxl6l-python3.13-opaque-1.0.1 \
  /nix/store/ywbslk7ip4agrh23aih2ykp7bnpv3b3s-python3.14-opaque-1.0.1 \
  /nix/store/dvml7jmlwgvn35d7h4pl4ls383q7aswz-python3.13-pyoprf-0.9.4 \
  /nix/store/hnqshmpcfqsgdj40pys07d0q26v7xwsi-python3.14-opaque-1.0.1-dist \
  /nix/store/jz3vn79q4hrry4jn40a3vnpi98jfigsi-python3.14-pysodium-0.7.19-dist \
  /nix/store/7v7b30qgirgjjfhanc9m19dcgd4rw9lh-python3.13-pysodium-0.7.19-dist \
  /nix/store/5hmwvspfzad87gzz8h903nc4k4lv358v-python3.14-pyoprf-0.9.4 \
  /nix/store/9ciawvq5xqn71zkkjr18fw0y2xkcyqvn-python3.13-pyoprf-0.9.4-dist \
  /nix/store/y9vxmdlgwvklww7yx0j29a2lzkwvhsn8-python3.13-pysodium-0.7.19
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.opaque
- python313Packages.pysodium
- python314Packages.opaque
- python313Packages.pyoprf
- python314Packages.pysodium
- python314Packages.pyoprf
- pwdsphinx

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- python313Packages.opaque
- python313Packages.pysodium
- python314Packages.opaque
- python314Packages.pyoprf
- python314Packages.pysodium
- pwdsphinx
- python313Packages.pyoprf

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 6 packages built:

- python313Packages.opaque
- python313Packages.pyoprf
- python313Packages.pysodium
- python314Packages.opaque
- python314Packages.pyoprf
- python314Packages.pysodium
