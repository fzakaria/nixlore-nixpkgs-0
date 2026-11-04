From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.archspec: 0.2.5 -> 0.2.9
Date: Wed, 04 Nov 2026 08:58:57 +0000
Message-ID: <523082.c6626834848@nixpkgs.nixlore.dev>
In-Reply-To: <523082@nixpkgs.nixlore.dev>
References: <523082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523082#issuecomment-6626834848
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 523082`
Commit: [`8c076ee3d734e1253aa6ec9ee0eaa65f5c298308`](https://github.com/NixOS/nixpkgs/commit/8c076ee3d734e1253aa6ec9ee0eaa65f5c298308) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c076ee3d734e1253aa6ec9ee0eaa65f5c298308..pull/523082/head))
Merge: [`d7ae8a17d692fa7259966b4588bfcaf98036e988`](https://github.com/NixOS/nixpkgs/commit/d7ae8a17d692fa7259966b4588bfcaf98036e988)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41803091147/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dar5dyqqgvniadlrhr6p18gqx4pdkgib-python3.14-hpccm-26.1.0-dist \
  /nix/store/27mahs963gwp708llzyqkfwd8h84xm6i-python3.14-conda-26.9.4 \
  /nix/store/4g3qqb8yn2lg750882ckbz1nwqhr8cvs-python3.14-hpccm-26.1.0-dist \
  /nix/store/ya0yk4nm3m6wkqlg22ffh54mzcjk554l-python3.13-conda-26.9.4 \
  /nix/store/cbxhics4kz0mbcyl8dlwjnm818z3y2fg-python3.14-archspec-0.2.7-dist \
  /nix/store/p7n1zhh8baqjffc1jp6pj60lwxhqnzlw-python3.14-conda-26.9.4-dist \
  /nix/store/i887pciqq7iz90jnxc3kwnk58l7kfwz4-python3.14-hpccm-26.1.0 \
  /nix/store/b5dydf0igvbkmbwaf4wdfkw7nw743wfg-python3.13-conda-26.9.4-dist \
  /nix/store/xbw9qsij2hm4b5h581dvfd9hhwx1bvp5-python3.13-hpccm-26.1.0 \
  /nix/store/1fnccr629n03i71f1cvf5mhhrixdpz9b-python3.14-archspec-0.2.7 \
  /nix/store/91yqw2m7li9gcdc4l1iyzwq80ai4960g-python3.13-archspec-0.2.7-dist \
  /nix/store/rrdj5d4fvwaknkxlhkfsy0cnfx21jfgd-python3.13-archspec-0.2.7 \
  /nix/store/74nmn7610chkv88b9rk6avkjl149k0g9-python3.13-hpccm-26.1.0-dist \
  /nix/store/gh79fagxvxnsid168wkf4crbacar76mb-python3.14-hpccm-26.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qbj9zpf0nb4pcrimkwdcx1mb4yg4p5f6-python3.13-conda-26.9.4-dist \
  /nix/store/v14hrrk5mqp9np7m7mbik40wpxljnnqq-python3.14-archspec-0.2.7-dist \
  /nix/store/k5jglghb80zhkgjqy03wk6k5m16hdzg3-python3.13-conda-26.9.4 \
  /nix/store/v79xri2k8h9m2zlv9bkc28rb4i6valy6-python3.14-conda-26.9.4 \
  /nix/store/jrp9r32b9zlys5fh1430qf3r02f1ysqf-python3.14-conda-26.9.4-dist \
  /nix/store/xn7mcka36zz65fphpmrn36flf2qa6wkd-python3.13-archspec-0.2.7-dist \
  /nix/store/kcml51yxagribddg5g2win3wsjhw67bi-python3.14-archspec-0.2.7 \
  /nix/store/qi35np6hp92dhgn1gff5s9ky1hsvy24g-python3.13-archspec-0.2.7
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- hpccm
- python313Packages.hpccm
- python314Packages.archspec
- python313Packages.archspec
- python314Packages.hpccm
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.archspec
- python313Packages.archspec
- python314Packages.conda
- python313Packages.conda

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.archspec
- python313Packages.conda
- python314Packages.archspec
- python314Packages.conda
