From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Sat, 20 Sep 2025 01:40:20 +0000
Message-ID: <436583.c3314376374@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3314376374
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`77582425feab778320ba37923547e3695668c426`](https://github.com/NixOS/nixpkgs/commit/77582425feab778320ba37923547e3695668c426) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77582425feab778320ba37923547e3695668c426..pull/436583/head))
Merge: [`f55ab8b0c8d935cd0a1010eff71d575e9d65b2a8`](https://github.com/NixOS/nixpkgs/commit/f55ab8b0c8d935cd0a1010eff71d575e9d65b2a8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17873122524

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/14fi6502ak9qpz458bmfv42szah6rml6-vm-test-run-radicle-ci-broker \
  /nix/store/5jh617sa551ysdjg8nbpcmbnssg28hm2-radicle-ci-broker-0.20.1 \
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
  /nix/store/h30baj9xy2zq9ypwm0hkbx2j89ica9gr-radicle-ci-broker-0.20.1 \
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
  /nix/store/0y1kmm27r7l13cy805cxdj56mdc3cgvz-radicle-ci-broker-0.20.1 \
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
  /nix/store/rr8aqcj8rqc3gjdrqqy1nz6hl99d10p4-radicle-ci-broker-0.20.1 \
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
