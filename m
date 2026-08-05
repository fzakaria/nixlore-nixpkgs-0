From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [26.05] radicle-node{,-unstable}: 1.9.1 -> 1.10.0
Date: Wed, 05 Aug 2026 22:17:37 +0000
Message-ID: <549669.c5198033438@nixpkgs.nixlore.dev>
In-Reply-To: <549669@nixpkgs.nixlore.dev>
References: <549669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549669#issuecomment-5198033438
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 549669 -a radicle-node-unstable.tests -a radicle-node.tests`
Commit: [`17b25c40afdd3fae651eb97c818db44bbac49d20`](https://github.com/NixOS/nixpkgs/commit/17b25c40afdd3fae651eb97c818db44bbac49d20) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17b25c40afdd3fae651eb97c818db44bbac49d20..pull/549669/head))
Merge: [`eca63d982ccb42df617df3177196c2d25b15cb89`](https://github.com/NixOS/nixpkgs/commit/eca63d982ccb42df617df3177196c2d25b15cb89)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31046894982/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g98y6sgjpq1jyj7xyydlm40npp9wrkps-radicle-ci-broker-0.30.0 \
  /nix/store/0yb7knqlksc3874j1xm94zl1fwhlx80m-radicle-node-basic-test \
  /nix/store/5kr7b27h58m5zk4kxq6dkq8722hi45jc-radicle-tui-0.7.0 \
  /nix/store/59aq77s2bynmrqx9p2nn0rrsvd8zlvy0-vm-test-run-radicle-ci-broker \
  /nix/store/xgj04n4q25zbzl2v6z2cjzw8ndng938k-radicle-job-0.6.0 \
  /nix/store/drgb29fzh54j2qdw9a3s4c5i13mf5zk6-radicle-native-ci-0.14.0 \
  /nix/store/1iswnhgaxk1c6i83qx5v4iwpiv88waa1-radicle-desktop-0.14.0 \
  /nix/store/k4s3i8f5vbszvw7hn73wgm6p9q5cl3ci-vm-test-run-radicle \
  /nix/store/fj11y415q8kdnvpn5w0l0smx0drnsxf7-radicle-node-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/i5wrsdqxwkr1sn2943gwzdqlvcfjkkp9-radicle-node-basic-test \
  /nix/store/vr4xbfpgn702wx9w6mkjc0nf6qnk4w5v-radicle-job-0.6.0 \
  /nix/store/vl2ib665zj3ha2yj81pvjp3c9l1df6k9-radicle-node-1.10.0 \
  /nix/store/cv2yjjsls8cxg082gq193m2v1rqzyp9d-radicle-native-ci-0.14.0 \
  /nix/store/0m76r6f9vwj86myqkvdhs8r1p308lchp-radicle-desktop-0.14.0 \
  /nix/store/0b3spzky8fr5bn8dn18g4m8qc5rp5gar-radicle-tui-0.7.0 \
  /nix/store/4p2w5f33i5bk1xz58jxsrhqclp42igir-radicle-ci-broker-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/v6g8iacb57kxfsqrzw9fm4mp4g935lg8-radicle-ci-broker-0.30.0 \
  /nix/store/93bcic5sdks5b9p8hp9c4bac23qb3mcm-radicle-native-ci-0.14.0 \
  /nix/store/0ra9g6dyp2qrvjxxgk550zkwsqji084z-radicle-node-1.10.0 \
  /nix/store/li3wkc1f3yym0mk0ih499aswizlghx7w-radicle-job-0.6.0 \
  /nix/store/h2l79w0hdb42j3ark5pijqv5mz86fm0b-radicle-tui-0.7.0 \
  /nix/store/rsynzx20wcis1bd1d5gf7syfksvr50kf-radicle-node-basic-test \
  /nix/store/897h8hjvjp16ahlb1vqym7rb0j41v8n6-radicle-desktop-0.14.0
```
---
### `x86_64-linux`
:white_check_mark: 9 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui
:grey_question: 2 packages not supported on this runner:

- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
