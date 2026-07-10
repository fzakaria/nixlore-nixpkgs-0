From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: fix building with musl
Date: Fri, 10 Jul 2026 10:30:46 +0000
Message-ID: <540039.c4934413964@nixpkgs.nixlore.dev>
In-Reply-To: <540039@nixpkgs.nixlore.dev>
References: <540039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540039#issuecomment-4934413964
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540039`
Commit: [`319fb99e3283a92440a7c717599b7653b9abc133`](https://github.com/NixOS/nixpkgs/commit/319fb99e3283a92440a7c717599b7653b9abc133) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/319fb99e3283a92440a7c717599b7653b9abc133..pull/540039/head))
Merge: [`7cac7f2b4416cfb638ff0267c5b246895ebb0096`](https://github.com/NixOS/nixpkgs/commit/7cac7f2b4416cfb638ff0267c5b246895ebb0096)

Logs: https://github.com/hmenke/nixpkgs-review-gha/actions/runs/29080799194/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://hmenke.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    hmenke.cachix.org-1:Vxo5V5+3AoKc+zu/3MQaUqhPYtUfMwlu27jRYE3JZ/8=
  ' \
  /nix/store/hk8vqzs1h08pgp5awygw6p1lmfmr0cnn-fizz-2026.01.19.00-bin \
  /nix/store/ma71wr600pyclgkhms4r2vc3mfznz9m2-fbthrift-2026.01.19.00-lib \
  /nix/store/f7yvvzflz5dcpz181nd4cv9011ij5qwp-fizz-2026.01.19.00-dev \
  /nix/store/zbr5wr2rw4am6r2ca1x5biinq5nrr1dy-mvfst-2026.01.19.00-bin \
  /nix/store/mfqf5hi607idysizql8l9043sj3an1g3-python3.13-pywatchman-3.0.0 \
  /nix/store/xn4sgwim68nn64d1590j9693bhyzs6i7-python3.14-pywatchman-3.0.0-dist \
  /nix/store/grrvicm2spiwln9d891wd3n4y8dvrsk6-fbthrift-2026.01.19.00 \
  /nix/store/0v0q5ncxsy6mdssrlkb1kb7h08r18222-python3.14-pywatchman-3.0.0 \
  /nix/store/2qxdmmx64mbwpxgpk1f0gg69virskdyf-folly-2026.01.19.00 \
  /nix/store/nm6lhsyndd1a48gihwhayqkvv681kd4j-python3.13-pywatchman-3.0.0-dist \
  /nix/store/rnnlqnb5j1fpgcx9fy9zfmjjnp37s5h4-fb303-2026.01.19.00-dev \
  /nix/store/7ppcl4f2i8lvk4lpf7h7h5sbi6c1rpyn-wangle-2026.01.19.00-dev \
  /nix/store/dwvifv8rz4pybras1kj4dnhq0phvimgj-fb303-2026.01.19.00 \
  /nix/store/0n15vsyd9w4nymdhmra3pnkzsbby6qx3-wdt-1.27.1612021-unstable-2026-06-26 \
  /nix/store/s5k4rfcbl2hsz3zfakraa8dqy7qqp30b-folly-2026.01.19.00-dev \
  /nix/store/c0a835727a5w85ia6zbgfi041ybj93pb-fizz-2026.01.19.00 \
  /nix/store/vv59ca60v0mzvmmbwms20vakj8v0x73b-wangle-2026.01.19.00 \
  /nix/store/sn5qch6lk2dh5442nqphj7xn84j2asrv-edencommon-2026.01.19.00 \
  /nix/store/8zhnam85zwcs43lky8sv63g7k3vx64kj-watchman-2026.01.19.00 \
  /nix/store/gp73sqiv6rjw18gxdkjklklnk995idjd-rs-git-fsmonitor-0.2.0 \
  /nix/store/avyfjms3vn37b8ri32ddi5050bmjbp2f-mvfst-2026.01.19.00 \
  /nix/store/n0d8pxp1d87ay0wymdyn98mc280qy3dl-mvfst-2026.01.19.00-dev \
  /nix/store/30b7ah4i1n5sk8lhmfic2yw1lyqygqxi-edencommon-2026.01.19.00-dev
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman
- wdt

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 11 packages failed to build:

- edencommon
- fb303
- fbthrift
- fizz
- folly
- mvfst
- python313Packages.pywatchman
- python314Packages.pywatchman
- rs-git-fsmonitor
- wangle
- watchman
