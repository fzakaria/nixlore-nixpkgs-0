From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Wed, 10 Sep 2025 13:22:21 +0000
Message-ID: <436583.c3274966867@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3274966867
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`5d3073bb2edbaec573ef89b0211071a7325f7bfe`](https://github.com/NixOS/nixpkgs/commit/5d3073bb2edbaec573ef89b0211071a7325f7bfe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d3073bb2edbaec573ef89b0211071a7325f7bfe..pull/436583/head))
Merge: [`cbd8f8e4c10bd0ab76cee8f4ad27b3ce2e074fb5`](https://github.com/NixOS/nixpkgs/commit/cbd8f8e4c10bd0ab76cee8f4ad27b3ce2e074fb5)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17613222448

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k3idfcfsrpg6i1dsxs3k549vzpmhq1l3-radicle-ci-broker-0.20.0 \
  /nix/store/4vfzph0v32fas99lhwg1avvvcppp927i-radicle-native-ci-0.11.1 \
  /nix/store/dxxfbw6pzbf4rjxc1bkw9wcpqn4yavfa-vm-test-run-testers-lychee-link-check-run \
  /nix/store/r6ws386j44ssdrsmydfy5rrdhfjbwviw-vm-test-run-nixosTest-test \
  /nix/store/axjd59hgnfc6sn2rihn6mrzy6062fbxp-vm-test-run-runNixOSTest-test \
  /nix/store/2jgmsr7hd7pnw1p5h5f85ibifpyxvx8q-vm-test-run-nixpkgs-trivial-builders-references
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hx6wgxw9any1jnqjppf1n16779ipaawz-radicle-ci-broker-0.20.0 \
  /nix/store/yj3lba1vn1ng67zfvzf3989wqcvb3dzk-radicle-native-ci-0.11.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3wdzavpk601isxdsq30wh1qrp6p0f0yz-radicle-ci-broker-0.20.0 \
  /nix/store/c925651kfsb2z17g34psq2jbqn32ry77-radicle-native-ci-0.11.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/blhimh01li3braz3bmcmc0bvyclgz2l6-radicle-ci-broker-0.20.0 \
  /nix/store/vh2p24rdp24j7k23s783sccna390k2jd-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-native-ci
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :grey_question: 2 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- tests.devShellTools.nixos

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 6 packages not supported by the current system:

- nixosTests.radicle-ci-broker
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 2 packages not supported by the current system:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 3 packages not supported by the current system:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.radicle-ci-broker
