From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-node: 1.6.1 -> 1.7.0; radicle-node-unstable: 1.7.0-rc.1 -> 1.7.0
Date: Wed, 18 Mar 2026 18:00:07 +0000
Message-ID: <501062.c4084541553@nixpkgs.nixlore.dev>
In-Reply-To: <501062@nixpkgs.nixlore.dev>
References: <501062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501062#issuecomment-4084541553
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501062 -a radicle-node.tests -a radicle-node-unstable.tests -a nixosTests.radicle-ci-broker`
Commit: [`df2250551424792df52c57d628469bbee593f81b`](https://github.com/NixOS/nixpkgs/commit/df2250551424792df52c57d628469bbee593f81b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df2250551424792df52c57d628469bbee593f81b..pull/501062/head))
Merge: [`1443b08b08672e678f64fdcca1b002499c35f815`](https://github.com/NixOS/nixpkgs/commit/1443b08b08672e678f64fdcca1b002499c35f815)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23259180011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501062-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fss33ra28sl8w0k3lmjki6901vjpzpf8-vm-test-run-radicle-ci-broker \
  /nix/store/14k0qnm6b6zpfpcykcwqxb8p0arfrdma-radicle-ci-broker-0.26.0 \
  /nix/store/1c9xnfqv5xwi9a5nsz2w9pkym5dm8zqj-radicle-desktop-0.8.0 \
  /nix/store/4l9gs2qqb3w0fcyclp27l10ncip5wxaz-radicle-job-0.5.1 \
  /nix/store/9br77rn5k2qcpw42w18srq92qyf8pbi8-radicle-native-ci-0.13.0 \
  /nix/store/44yabgsli0cw80kffganvsgm3m10v7if-radicle-node-1.7.0 \
  /nix/store/rykckkd08k2a0s31v3h25dm2hqb40cg7-radicle-node-basic-test \
  /nix/store/2rb1pfnnrm1m2jms79lm2v8s6r57vqfg-vm-test-run-radicle \
  /nix/store/basr6w6c2jrvr5fvqcf4nsrz1yy4rvrz-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501062-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wj6blkagkx3l5q9ba7nnii58q7ji6c2g-radicle-ci-broker-0.26.0 \
  /nix/store/jwkmafbhh7bdgphlmv1kw3v9zjs6nhdr-radicle-desktop-0.8.0 \
  /nix/store/xvfgcckdkx710vwpp117fm2f3cfgy2s9-radicle-job-0.5.1 \
  /nix/store/2cpga98z2xcbg7d8nak6354av8m26vmb-radicle-native-ci-0.13.0 \
  /nix/store/jczsszl5wfmys44yvycx10nv0hfvai3g-radicle-node-1.7.0 \
  /nix/store/65i523zwh3010jr2qgr84yld5jc30r8k-radicle-node-basic-test \
  /nix/store/5dxz0xg85765zgnp7rbprfmrfmyb2jyc-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501062-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6d1dzz935srg19rvd4rf1f1ngqrc4xq6-radicle-ci-broker-0.26.0 \
  /nix/store/r7xfygs6cnak8z39c56yim9sah437xgg-radicle-desktop-0.8.0 \
  /nix/store/jzwy9p7csnjg3wmxvmzz1fsliq028yi5-radicle-job-0.5.1 \
  /nix/store/6gr1h5fcwp0m1ca4a5jfv0d7f2al7b90-radicle-native-ci-0.13.0 \
  /nix/store/d39hn2vg8ql7i800dwdmz8zgh29nz8pb-radicle-node-1.7.0 \
  /nix/store/i7imx3v17wkw7fq83yi28kpcf6xmik0g-radicle-node-basic-test \
  /nix/store/7in3jhnqs78m2w6pzwpbbsmhp8yagv7k-radicle-tui-0.7.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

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

  :white_check_mark: 7 packages built:

- radicle-ci-broker
- radicle-desktop
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker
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

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
