From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sagemaker-core: 1.0.78 -> 1.0.79
Date: Thu, 26 Nov 2026 01:50:00 +0000
Message-ID: <593256.c7180182243@nixpkgs.nixlore.dev>
In-Reply-To: <593256@nixpkgs.nixlore.dev>
References: <593256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593256#issuecomment-7180182243
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593256`
Commit: [`c72713214cfbb0ed81b5ce27feabc6783198d869`](https://github.com/NixOS/nixpkgs/commit/c72713214cfbb0ed81b5ce27feabc6783198d869) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c72713214cfbb0ed81b5ce27feabc6783198d869..pull/593256/head))
Merge: [`2e76b39109030ef16e13158aa2e278c6ba938158`](https://github.com/NixOS/nixpkgs/commit/2e76b39109030ef16e13158aa2e278c6ba938158)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45737815742/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwmnx7nas0ms3w26w4h8vc3fdc1w25j5-python3.13-sagemaker-2.256.1-dist \
  /nix/store/ym33c371az0xbq2svz13izm90xzkafwx-python3.13-sagemaker-core-1.0.79 \
  /nix/store/2m52587zrxc898gq2gjs0j6q83qssrys-python3.13-sagemaker-2.256.1 \
  /nix/store/gxlj2mfd97g592qlix2a2vlp91lg4r6z-python3.14-sagemaker-core-1.0.79-dist \
  /nix/store/dvcd92r6fkcqsd36309xvpd0gwps76pv-python3.13-sagemaker-core-1.0.79-dist \
  /nix/store/8qg9i7pcs4d1raig2bv186hyhnpwf3q6-python3.14-sagemaker-core-1.0.79
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s3pnmln12a2hwjxkls2ssry404q421mw-python3.13-sagemaker-2.256.1 \
  /nix/store/cpr14pk44nlpqv7lsjdrx35mcwwmz984-python3.14-sagemaker-core-1.0.79-dist \
  /nix/store/5216lkpcw3lg545qwc0wjs3dhpq816kk-python3.13-sagemaker-core-1.0.79 \
  /nix/store/9qkfnjmnzqv18j0kka7kcs04fcnma999-python3.14-sagemaker-core-1.0.79 \
  /nix/store/k7m8d41yncj4dirgrd6lafiifw64mipc-python3.13-sagemaker-core-1.0.79-dist \
  /nix/store/7xjzf3pcrzvrq2krr88q0dd2v14njhcj-python3.13-sagemaker-2.256.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qa8gwf24nj6xg50sqg5661j5wc77h4kr-python3.14-sagemaker-core-1.0.79-dist \
  /nix/store/139hwz12prj6pjb8929amygkkqn1yy5n-python3.13-sagemaker-core-1.0.79 \
  /nix/store/h9h488silmh272jix54mkhvwwfh6n59s-python3.14-sagemaker-core-1.0.79 \
  /nix/store/axdw5rjb145jfvr5zmp0v3ikw7zy4wzq-python3.13-sagemaker-2.256.1-dist \
  /nix/store/143p8yhavyg9xrf0350ksjdzliiax0gw-python3.13-sagemaker-2.256.1 \
  /nix/store/vfq77jfngf3bkv8dsv22ix7qzja1hh4a-python3.13-sagemaker-core-1.0.79-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.sagemaker-core
- python313Packages.sagemaker-core
- python313Packages.sagemaker

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.sagemaker-core
- python314Packages.sagemaker-core
- python313Packages.sagemaker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.sagemaker
- python313Packages.sagemaker-core
- python314Packages.sagemaker-core
