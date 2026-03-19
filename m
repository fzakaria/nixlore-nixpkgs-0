From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-node{,-unstable}: 1.7.0 -> 1.7.1
Date: Thu, 19 Mar 2026 22:41:39 +0000
Message-ID: <501401.c4093778819@nixpkgs.nixlore.dev>
In-Reply-To: <501401@nixpkgs.nixlore.dev>
References: <501401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501401#issuecomment-4093778819
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501401 -a nixosTests.radicle-ci-broker -a radicle-node.tests -a radicle-node-unstable.tests`
Commit: [`c479a005127f16c3f08e4529721dea80c0400c77`](https://github.com/NixOS/nixpkgs/commit/c479a005127f16c3f08e4529721dea80c0400c77) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c479a005127f16c3f08e4529721dea80c0400c77..pull/501401/head))
Merge: [`b67fff0bd57a6172a712b218a3f0cc386182b100`](https://github.com/NixOS/nixpkgs/commit/b67fff0bd57a6172a712b218a3f0cc386182b100)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23320171695

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501401-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wfz8531hh6a3ia52a6fvv5fypwp4fwhf-vm-test-run-radicle-ci-broker \
  /nix/store/9vlcd69jqhqda8yrsllgw5377mb9hsnv-radicle-ci-broker-0.26.0 \
  /nix/store/hlvw63rzb7v6g8vvyxsizc9layzhpsrm-radicle-desktop-0.8.0 \
  /nix/store/a1sbki4jg11f12hrn6hqzw985a6sf5v5-radicle-job-0.5.1 \
  /nix/store/abhgbd0yy01cpx3gcyp467w5f35mpfal-radicle-native-ci-0.13.0 \
  /nix/store/1dsdmphnq0r0k2qkvc25vrvhrpwnm03j-radicle-node-1.7.1 \
  /nix/store/2dac77wkyc7z9gl6l2dd4cnarg8ph6ry-radicle-node-basic-test \
  /nix/store/n80p65s5x0lmpsz4697r6f3x0b5xl4vm-vm-test-run-radicle \
  /nix/store/1qprq3p232hyajdqzcyd462rkyn6x9q4-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501401-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b62kwl9fzlqh044i7javw7mk17q2l3yf-radicle-ci-broker-0.26.0 \
  /nix/store/q4wv3wvvryiw2bgg26h7wxnhlkfsg9yg-radicle-desktop-0.8.0 \
  /nix/store/hbgy1aw1abgsnj97za8vj02c8vfxsl2h-radicle-job-0.5.1 \
  /nix/store/w8c2av30744plglj9ihk7msnq6yzvw4w-radicle-native-ci-0.13.0 \
  /nix/store/gynfy07mwwq78a0lvh4mm6izakc0ympk-radicle-node-1.7.1 \
  /nix/store/9jdqv89anbl7c8hdjv04l04kg7a51wg9-radicle-node-basic-test \
  /nix/store/0i6lsqq872jzwh56gclaqmqx99m3xj9s-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501401-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rclri2d7pig4pa8q40jzswpmld2ryrwx-radicle-ci-broker-0.26.0 \
  /nix/store/9cakf3c9irasn47ms1r7fcnwfzac3kzl-radicle-desktop-0.8.0 \
  /nix/store/bv1m9m225kpqm1am6x99zb7ccp0fzyjs-radicle-job-0.5.1 \
  /nix/store/x919k8kshxl61s8bi92gpy6823a8ddp5-radicle-native-ci-0.13.0 \
  /nix/store/kjvsbzf3rdn42ii8fz1ww70lcyqji6lq-radicle-node-1.7.1 \
  /nix/store/8m2hnl37shxnyiwni53cpb47ss5c0cbk-radicle-node-basic-test \
  /nix/store/r4xd56x91i6hbqav41j0w02r8fxgrym2-radicle-tui-0.7.0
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
