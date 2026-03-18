From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.11] radicle-node: 1.6.1 -> 1.7.0; radicle-node-unstable: 1.7.0-rc.1 -> 1.7.0
Date: Wed, 18 Mar 2026 20:11:00 +0000
Message-ID: <501103.c4085291727@nixpkgs.nixlore.dev>
In-Reply-To: <501103@nixpkgs.nixlore.dev>
References: <501103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501103#issuecomment-4085291727
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501103 -a radicle-node.tests -a radicle-node-unstable.tests -a nixosTests.radicle-ci-broker`
Commit: [`3be175daff86f66c6017dad211799409aa4acfb5`](https://github.com/NixOS/nixpkgs/commit/3be175daff86f66c6017dad211799409aa4acfb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3be175daff86f66c6017dad211799409aa4acfb5..pull/501103/head))
Merge: [`9f8273cc9a37043cc5899d50ceec2fe83f108012`](https://github.com/NixOS/nixpkgs/commit/9f8273cc9a37043cc5899d50ceec2fe83f108012)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23261976561

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501103-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/whv5zi7zcjwv1mva4mi15ynqrkq3d9aa-vm-test-run-radicle-ci-broker \
  /nix/store/h6s6v5dyp0ihzpwbyhrycg9w7k6q46w1-radicle-ci-broker-0.26.0 \
  /nix/store/gj8lrjciqsh782s9ngll485pdsdas2by-radicle-desktop-0.8.0 \
  /nix/store/7200z8snncwrvm4g5rh9wqi1y2ig5kqa-radicle-job-0.5.1 \
  /nix/store/0spyk441433vga54fgifw9df1i6lzdyz-radicle-native-ci-0.13.0 \
  /nix/store/fsll798hyylhpsw2zf69kdd3q1zm2zvh-radicle-node-1.7.0 \
  /nix/store/22q78wm7z6vas2q41lc881ymv13h4mw7-radicle-node-basic-test \
  /nix/store/ar59x5nyxircxqn23jv7i8l5mvknkdqv-vm-test-run-radicle \
  /nix/store/rpv9bnvdahdlzw7gnkpzb4f2zqxsy1ak-radicle-tui-0.7.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501103-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8hkjwz8gfgaxf3qr4axfi91qs953nqaw-radicle-ci-broker-0.26.0 \
  /nix/store/hanfa01s3kj7i0kzcqlxmlp546yhgih6-radicle-desktop-0.8.0 \
  /nix/store/6gykdvnjsrmnb9bfgh5dxl8vyn97pw3d-radicle-job-0.5.1 \
  /nix/store/3nvv7pdskjrdydm75bbwli2z2rmqz7z2-radicle-native-ci-0.13.0 \
  /nix/store/0lb0qiq17hvrj664n7psbdhr0csan77b-radicle-node-1.7.0 \
  /nix/store/f4rifx57s2y7qgndkmirl9vj8dr6nlwk-radicle-node-basic-test \
  /nix/store/zd1kqah5kvbs57x5wdjvfhrdgq7mxw28-radicle-tui-0.7.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501103-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/47rxxj94qhvsxaiwx82bc0bh42f2jnkk-radicle-ci-broker-0.26.0 \
  /nix/store/di2nvckm4rgwb16z6nqf8dhn7w6gd500-radicle-job-0.5.1 \
  /nix/store/1w104mc1mb9lq2hbxckb6lmscw9jqk81-radicle-native-ci-0.13.0 \
  /nix/store/fhjcbipq6xd8gk0p11h585apj88k9g57-radicle-node-1.7.0 \
  /nix/store/q15l94g3fykbky3wwry36wr5fkbvd6qk-radicle-node-basic-test \
  /nix/store/63qwv3kanf49lqfkkhjl300f2d0zx1pp-radicle-tui-0.7.0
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

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-job
- radicle-native-ci
- radicle-node (radicle-node-unstable)
- radicle-node.tests.basic (radicle-node-unstable.tests.basic)
- radicle-tui

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- radicle-node.tests.nixos-run (radicle-node-unstable.tests.nixos-run)
