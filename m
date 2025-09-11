From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] radicle-ci-broker: init at 0.21.0, radicle-native-ci: init at 0.11.1
Date: Thu, 11 Sep 2025 16:51:21 +0000
Message-ID: <436583.c3281850751@nixpkgs.nixlore.dev>
In-Reply-To: <436583@nixpkgs.nixlore.dev>
References: <436583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436583#issuecomment-3281850751
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 436583 -a nixosTests.radicle-ci-broker`
Commit: [`431301bda98cedc0c5c269bb846262242e4da747`](https://github.com/NixOS/nixpkgs/commit/431301bda98cedc0c5c269bb846262242e4da747) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/431301bda98cedc0c5c269bb846262242e4da747..pull/436583/head))
Merge: [`290cfbc0d0159e643fcdc5ab0458915d03cca944`](https://github.com/NixOS/nixpkgs/commit/290cfbc0d0159e643fcdc5ab0458915d03cca944)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17650196727

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-436583-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/nkrvg16z0g3pcp8sp2knl7pg4v1mym1f-vm-test-run-radicle-ci-broker \
  /nix/store/dvf4ahi8qwjs46wx92sai70q74d9k352-radicle-ci-broker-0.20.0 \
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
  /nix/store/3yzddmwqbd84ms0zc5wkacvwphvizhix-radicle-ci-broker-0.20.0 \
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
  /nix/store/pi51nsjax5png7pw2lwcqysr5683rak0-radicle-ci-broker-0.20.0 \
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
  /nix/store/0p22fk8559k3hi8n8bzzggnbf29gvmyx-radicle-ci-broker-0.20.0 \
  /nix/store/vh2p24rdp24j7k23s783sccna390k2jd-radicle-native-ci-0.11.1
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package still failing to build (also failed on master):

- tests.devShellTools.nixos

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 6 packages built:

- radicle-ci-broker
- radicle-native-ci
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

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
