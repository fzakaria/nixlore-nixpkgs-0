From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-node: 1.8.0 -> 1.9.0; radicle-node-unstable: 1.9.0-rc.3 -> 1.9.0
Date: Mon, 18 May 2026 21:22:22 +0000
Message-ID: <521635.c4482338989@nixpkgs.nixlore.dev>
In-Reply-To: <521635@nixpkgs.nixlore.dev>
References: <521635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521635#issuecomment-4482338989
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521635 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`5459a80df36b135456c295f56cad4c547fb6cbf6`](https://github.com/NixOS/nixpkgs/commit/5459a80df36b135456c295f56cad4c547fb6cbf6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5459a80df36b135456c295f56cad4c547fb6cbf6..pull/521635/head))
Merge: [`e2b06a3131dbefb1a850163210642b325090ecf8`](https://github.com/NixOS/nixpkgs/commit/e2b06a3131dbefb1a850163210642b325090ecf8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26057044764

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521635-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/sxjn20xc1m3qr9sb22qymx0s68v15gr9-vm-test-run-radicle-ci-broker \
  /nix/store/k9sqs0cf33qbyk15a8895d6c31iqf7m1-radicle-ci-broker-0.27.0 \
  /nix/store/9sklz5qwpxmw7hhbk14rp62qhh489bhs-radicle-desktop-0.10.0 \
  /nix/store/sfhrbvb38h0i32hpq6rpmjli51qiypzf-radicle-job-0.6.0 \
  /nix/store/b70f2v09yh0y89rfp2mx7gac55979bf2-radicle-native-ci-0.14.0 \
  /nix/store/rd2g7zpidsch4yx04id88mgc068fdf10-radicle-node-1.9.0 \
  /nix/store/mq8lsax9rk1mvmivb04v2k7n52vfmwgr-radicle-node-basic-test \
  /nix/store/qcwa8d97xnnk7gjxq78sra0j5ljv2d3r-vm-test-run-radicle \
  /nix/store/lfax4va9q37kw8ci221fkivgb5nqmjrw-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521635-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/waxv4v85y07wgksl0pzxhb02jsdwbn1d-radicle-ci-broker-0.27.0 \
  /nix/store/6pa2m279clxk3l0vibfbjz2h9n9639g4-radicle-desktop-0.10.0 \
  /nix/store/wi4pzj2drz89c51iyw18qd5r1ibiaqgv-radicle-job-0.6.0 \
  /nix/store/pv0g7s46s0xwijgvf85bsk7wdhgv80s0-radicle-native-ci-0.14.0 \
  /nix/store/yg81dd6r801m73rb755wzkbri18f071y-radicle-node-1.9.0 \
  /nix/store/g0mcf8xzdpmgrxmrki2bxlf3bcsv6bcj-radicle-node-basic-test \
  /nix/store/avx79rc413f07mgq5zx764la7nadsx06-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521635-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pvmqmpx3zc8cqkx8ksxjmjpp4yadv3va-radicle-ci-broker-0.27.0 \
  /nix/store/0v9smpr3ry50jvi7sndkznm95i6apkrf-radicle-desktop-0.10.0 \
  /nix/store/4ccaqsbn4744jfhz454x0zjlfwk7sps6-radicle-job-0.6.0 \
  /nix/store/pzk2sjyscx8a60hg86r92kddq218lxl0-radicle-native-ci-0.14.0 \
  /nix/store/32gp4bkylp1cm15hw9q4xqai67mdd3s1-radicle-node-1.9.0 \
  /nix/store/xgcd49i6ddms7cifhhicqaypl6il335m-radicle-node-basic-test \
  /nix/store/pk2r22alf6fvw5z737a08sfjfkj2g9pv-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)

  :white_check_mark: 8 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
- radicle-tui

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker (radicle-node-unstable.tests.ci-broker, radicle-node.tests.ci-broker)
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

  :grey_question: 3 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.ci-broker (radicle-node-unstable.tests.ci-broker)
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
