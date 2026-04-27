From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.8.0 -> 1.9.0-rc.1
Date: Mon, 27 Apr 2026 16:12:55 +0000
Message-ID: <514081.c4328578941@nixpkgs.nixlore.dev>
In-Reply-To: <514081@nixpkgs.nixlore.dev>
References: <514081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514081#issuecomment-4328578941
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 514081 -a radicle-node-unstable.tests`
Commit: [`4e9f7cf1f3dd1a7651fb1dcf129f75a10d2d40eb`](https://github.com/NixOS/nixpkgs/commit/4e9f7cf1f3dd1a7651fb1dcf129f75a10d2d40eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4e9f7cf1f3dd1a7651fb1dcf129f75a10d2d40eb..pull/514081/head))
Merge: [`36f25c58e2dd76eb32aa15f2fdb5edb6f27ce898`](https://github.com/NixOS/nixpkgs/commit/36f25c58e2dd76eb32aa15f2fdb5edb6f27ce898)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25005067700

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514081-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/caqcpxiblnymq5wm221rsmb3nchjc3xy-radicle-node-1.9.0-rc.1 \
  /nix/store/x92x6njg1fc9k641y6clz38qcvz6hh3s-radicle-node-basic-test \
  /nix/store/67lmzlnwykvic0qlj1bj4xlwyj2m19zl-vm-test-run-radicle-ci-broker \
  /nix/store/ns6w6zi4p9c9lnnq8w79aiq0v211imjn-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-514081-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5czzi41nvs3q2qa34xq1asm2lwrf1bps-radicle-node-1.9.0-rc.1 \
  /nix/store/dl9bmhhdkxq884xj32ina5hahigdgkx1-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-514081-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9dvbcrc3dhaxplvkfb8jsy9zfvqa6fyq-radicle-node-1.9.0-rc.1 \
  /nix/store/ch5l897fgj0l632fl9li554nrk7fyy7a-radicle-node-basic-test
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

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
