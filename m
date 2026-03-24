From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.7.1 -> 1.8.0-rc.2
Date: Tue, 24 Mar 2026 17:53:08 +0000
Message-ID: <503104.c4120272677@nixpkgs.nixlore.dev>
In-Reply-To: <503104@nixpkgs.nixlore.dev>
References: <503104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503104#issuecomment-4120272677
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503104 -a radicle-node-unstable.tests`
Commit: [`fc749563254fcd81ee0b93d049efac361180050e`](https://github.com/NixOS/nixpkgs/commit/fc749563254fcd81ee0b93d049efac361180050e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc749563254fcd81ee0b93d049efac361180050e..pull/503104/head))
Merge: [`8d7a69ea1b0600ef1b1fa94d0ab0e3c4c97e00fa`](https://github.com/NixOS/nixpkgs/commit/8d7a69ea1b0600ef1b1fa94d0ab0e3c4c97e00fa)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23503591615

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503104-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/57lrhjhvcdm00vcg1d93zkis0i9n1dx7-radicle-node-1.8.0-rc.1 \
  /nix/store/ch8kv9hmxk12r1fhdc8c28csysafb8gn-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503104-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zhkqxz349bhhqsdkhmsyj2a6assa4n71-radicle-node-1.8.0-rc.1 \
  /nix/store/qw4ay8726gv0sfn9r7lcycvr59xza3pc-radicle-node-basic-test
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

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
