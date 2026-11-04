From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fizz: 2026.07.27.00 -> 2026.11.23.00
Date: Wed, 04 Nov 2026 09:10:54 +0000
Message-ID: <554799.c6627078299@nixpkgs.nixlore.dev>
In-Reply-To: <554799@nixpkgs.nixlore.dev>
References: <554799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554799#issuecomment-6627078299
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 554799`
Commit: [`b4f52ba33150664c2e33e4537c769a15bd19a25c`](https://github.com/NixOS/nixpkgs/commit/b4f52ba33150664c2e33e4537c769a15bd19a25c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4f52ba33150664c2e33e4537c769a15bd19a25c..pull/554799/head))
Merge: [`21678821290e5407e6436c2d0f18496d3ba47e33`](https://github.com/NixOS/nixpkgs/commit/21678821290e5407e6436c2d0f18496d3ba47e33)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41799922623/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lmw1j77zwd6cha2zb314bx6xfnavdx5n-fizz-2026.10.26.00-dev \
  /nix/store/59d164baj02pvfvr3nz4i85kz84d6mlg-wangle-2026.07.27.00-dev \
  /nix/store/i812fj5jq99pda5dihdr5q6la96s37jg-fizz-2026.10.26.00-bin \
  /nix/store/vlz3vhxnpixwjxc3cscrff2ar7xkmq6a-mvfst-2026.07.27.00 \
  /nix/store/shgcarshdq2kwcf153819cq2i0ci215n-fizz-2026.10.26.00 \
  /nix/store/ss68snzl99nzfmcr6r6nrm34lpi4cm50-mvfst-2026.07.27.00-dev \
  /nix/store/7jwnmw7i5gsgzrbmqm9gmhbhs4lmarmq-wangle-2026.07.27.00
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bz7bbsi232x9qp6gzqkzrfkf76q5jjg-fizz-2026.10.26.00 \
  /nix/store/sk58grgr97ch01kqw5dl9jvmjwmr1x8m-fizz-2026.10.26.00-bin \
  /nix/store/rh1qxyd7k6i489f5y2qqx6bjxq5crvj0-wangle-2026.07.27.00-dev \
  /nix/store/rl2m4cijw7m51xwfsvxy9ciav0wyw3jy-fizz-2026.10.26.00-dev \
  /nix/store/iqkw74ygmggyjz6pbah912swqmdqdn42-mvfst-2026.07.27.00-dev \
  /nix/store/wpf8b0ra9p7aw942hm5lgcx1grcyzlbb-wangle-2026.07.27.00 \
  /nix/store/m6xi0a8xpjrwknhhg963g7qlz6yibkzk-mvfst-2026.07.27.00
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srcraz394w2w7hbj8l1sqnq9v1qmgf5f-wangle-2026.07.27.00-dev \
  /nix/store/gxn167yi1wd0nzh6b3ysd6ld5l2z8rnz-fizz-2026.10.26.00-bin \
  /nix/store/5yv1s5f7b0kmxdaj303wjhambp26l1sz-mvfst-2026.07.27.00 \
  /nix/store/817j4jan03g8sjw9wdicc1afcvc103ns-mvfst-2026.07.27.00-dev \
  /nix/store/ixvvxqc1dmkmmaxjhbi914djl297wsyj-fizz-2026.10.26.00-dev \
  /nix/store/7vp9nzpqmvqizb4y2p6fhqwc6rbwy2f4-fizz-2026.10.26.00 \
  /nix/store/ns9fnbcy8ik6rvk61ijgavp3g3nq08wi-wangle-2026.07.27.00
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- watchman
- python314Packages.pywatchman
- python313Packages.pywatchman

  :white_check_mark: 3 packages built:

- fizz
- mvfst
- wangle

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- rs-git-fsmonitor
- watchman
- python313Packages.pywatchman
- python314Packages.pywatchman

  :white_check_mark: 3 packages built:

- fizz
- mvfst
- wangle

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- edencommon
- fb303
- fbthrift
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- watchman

  :white_check_mark: 3 packages built:

- fizz
- mvfst
- wangle
