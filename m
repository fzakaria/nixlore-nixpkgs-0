From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.comet-ml: 3.58.8 -> 3.58.9
Date: Fri, 06 Nov 2026 04:15:51 +0000
Message-ID: <583096.c6676725074@nixpkgs.nixlore.dev>
In-Reply-To: <583096@nixpkgs.nixlore.dev>
References: <583096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583096#issuecomment-6676725074
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583096`
Commit: [`ac605d67792a703c9aa0b010b930a2f5a4d0c70b`](https://github.com/NixOS/nixpkgs/commit/ac605d67792a703c9aa0b010b930a2f5a4d0c70b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ac605d67792a703c9aa0b010b930a2f5a4d0c70b..pull/583096/head))
Merge: [`6ec9f077d749e40015deec59e70b64d09d1a4bc7`](https://github.com/NixOS/nixpkgs/commit/6ec9f077d749e40015deec59e70b64d09d1a4bc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154811770/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1wff36wm98iv80snf3g48p4bw4195017-python3.14-comet-ml-3.58.9 \
  /nix/store/10nwnrfgq03zfj1m8h8383gyanqxqsa3-python3.14-comet-ml-3.58.9-dist \
  /nix/store/gm3f7sabg32i3bp8wwc8cqqw1v9a7p2r-python3.13-comet-ml-3.58.9-dist \
  /nix/store/vxab0qsglkblqqsjn6s2h9cadc64mv1v-python3.13-comet-ml-3.58.9 \
  /nix/store/w34j3v6llj4l1r2sy0jbl8ksdimf0xqn-python3.14-cometx-3.6.11-dist \
  /nix/store/adi5vxlq3ncbwawijzdgjgff7hd3pwx0-python3.13-cometx-3.6.11-dist \
  /nix/store/hjv5glzgvzm46znbvdjhr7y1liqg6l1s-python3.13-cometx-3.6.11 \
  /nix/store/qawjmbg7hb3w6ybfbwnh1hbdz5a7d9vk-python3.14-cometx-3.6.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nhkvpnhlzibxkkdwhqyz3syl15ifsn48-python3.14-cometx-3.6.11 \
  /nix/store/nmd5c2n2clmg918slgv8prx7xkfvr2zb-python3.13-cometx-3.6.11-dist \
  /nix/store/2w6f6hj17ymzk5bsid72xqfcx3pgn54c-python3.14-comet-ml-3.58.9-dist \
  /nix/store/yzkwg20la716bx3qfq4rs75rbznfw8r0-python3.14-cometx-3.6.11-dist \
  /nix/store/2whs205skpqbrzv454m53f848lar51vr-python3.13-comet-ml-3.58.9-dist \
  /nix/store/aa1lhm2zj2link5wbalmb599s2lsl6k8-python3.14-comet-ml-3.58.9 \
  /nix/store/9zbmsfdyri4acziq7pghhrk0w6pd9qv3-python3.13-comet-ml-3.58.9 \
  /nix/store/dp0c0hbl0fgdbfrm97r74rnvbkhs3lm9-python3.13-cometx-3.6.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8fywh12vql3444npy9fmb7a9d5vjxg07-python3.13-comet-ml-3.58.9 \
  /nix/store/lbkbf3067857siaibxcwlhqq9fvfl58x-python3.13-cometx-3.6.11-dist \
  /nix/store/2r77qrss4qbp1734rcirgrfq5mc6m6w1-python3.14-cometx-3.6.11 \
  /nix/store/snr5k2f9z62ia3i37zjbh396qca5zch1-python3.14-cometx-3.6.11-dist \
  /nix/store/s0yxasyan5ihfmcr5yrxl7n5lc6wxfzh-python3.13-cometx-3.6.11 \
  /nix/store/h7v9njbknwib4zbsisbs252lj7m1i6fr-python3.13-comet-ml-3.58.9-dist \
  /nix/store/9646300j1555cq256k01b5y5gidcvn1v-python3.14-comet-ml-3.58.9-dist \
  /nix/store/sm2l5116sl7xdvz91gspp46dqdsg7ins-python3.14-comet-ml-3.58.9
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.comet-ml
- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.cometx

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python314Packages.comet-ml
- python314Packages.cometx
- python313Packages.cometx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.comet-ml
- python313Packages.cometx
- python314Packages.comet-ml
- python314Packages.cometx
