From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.10.0-rc.1 -> 1.10.0-rc.2
Date: Wed, 22 Jul 2026 12:31:54 +0000
Message-ID: <544526.c5045796128@nixpkgs.nixlore.dev>
In-Reply-To: <544526@nixpkgs.nixlore.dev>
References: <544526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544526#issuecomment-5045796128
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`9667cdd`](https://github.com/Defelo/nixpkgs-review-gha/commit/9667cdd93107bb213bf8aebb8b38ee89e066af5a))

Command: `nixpkgs-review pr 544526 -a radicle-node-unstable.tests`
Commit: [`d8242388cbe18e762fae7014d83506836f05ecfa`](https://github.com/NixOS/nixpkgs/commit/d8242388cbe18e762fae7014d83506836f05ecfa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d8242388cbe18e762fae7014d83506836f05ecfa..pull/544526/head))
Merge: [`9502d4dbfe3150be11879c87638f37293901563c`](https://github.com/NixOS/nixpkgs/commit/9502d4dbfe3150be11879c87638f37293901563c)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29918791076/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pxp9zhaj47agx7biwk2jif9rhy8d6rfh-radicle-node-1.10.0-rc.2 \
  /nix/store/qz2bnc8wmz4mvsyivxrksykzz52rf6qf-radicle-node-basic-test \
  /nix/store/yl62x6l7d1l2kb4qk6nvgrr1ha38wci8-vm-test-run-radicle-ci-broker \
  /nix/store/gsi0zm2bkbjpxha8a46368bg9ka1ml9m-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xwvkkp5v9v485mykxn0hh6jm1f77igp5-radicle-node-1.10.0-rc.2 \
  /nix/store/r70nzy2pvzn0brpw8bni2kicscai8gsg-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3h2wib71hbpdz2qc7kz83a4cllvrrfny-radicle-node-1.10.0-rc.2 \
  /nix/store/5sldcaak7hr1ims7lxvpvm5nxb9h9z3q-radicle-node-basic-test
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
