From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Wed, 17 Sep 2025 15:46:20 +0000
Message-ID: <436583.c3303606512@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3303606512
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`9c01cff5f6b7d013c055953da8bb5de2a503f959`](https://github.com/NixOS/nixpkgs/commit/9c01cff5f6b7d013c055953da8bb5de2a503f959) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c01cff5f6b7d013c055953da8bb5de2a503f959..pull/436583/head))
Merge: [`4bf4648cc4fbef3cdd076175124c054668f3cdff`](https://github.com/NixOS/nixpkgs/commit/4bf4648cc4fbef3cdd076175124c054668f3cdff)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17802272548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1y295kp08j8ky2fs3p6r8r6s3aa6nz6k-vm-test-run-radicle-ci-broker \
  /nix/store/jia2q01xcymlq2lc32sb40p7byf59752-radicle-ci-broker-0.20.0 \
  /nix/store/4vfzph0v32fas99lhwg1avvvcppp927i-radicle-native-ci-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0sgw8scjnjdnvc8barkskngxy9l6jck7-radicle-ci-broker-0.20.0 \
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
  /nix/store/ra9c3mq98kwra3a6xrgpwzwhlgr1j21i-radicle-ci-broker-0.20.0 \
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
  /nix/store/frn8yb1c8gkjas4j7xwh93sp14n4607j-radicle-ci-broker-0.20.0 \
  /nix/store/vh2p24rdp24j7k23s783sccna390k2jd-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
