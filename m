From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.9.0-rc.1 -> 1.9.0-rc.3
Date: Thu, 07 May 2026 12:31:23 +0000
Message-ID: <517645.c4397112787@nixpkgs.nixlore.dev>
In-Reply-To: <517645@nixpkgs.nixlore.dev>
References: <517645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517645#issuecomment-4397112787
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517645 -a radicle-node-unstable.tests`
Commit: [`5fdd8bec8281e0b65b97f5298aa28ed17519093f`](https://github.com/NixOS/nixpkgs/commit/5fdd8bec8281e0b65b97f5298aa28ed17519093f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5fdd8bec8281e0b65b97f5298aa28ed17519093f..pull/517645/head))
Merge: [`e87793a5ecb4221a9d96338902a99c83f69ac694`](https://github.com/NixOS/nixpkgs/commit/e87793a5ecb4221a9d96338902a99c83f69ac694)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/25494101690

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517645-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zwia9jay6jclypkdap5029qadciykrld-radicle-node-1.9.0-rc.2 \
  /nix/store/k2vl0rk0aar1kw75bpqaxj8y0rbw3lbb-radicle-node-basic-test \
  /nix/store/lbcm1jazh27rvcllbzv77idnmcs6ks9f-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517645-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r5kfvyllpfs65li821y4vlccjcnn1zjx-radicle-node-1.9.0-rc.2 \
  /nix/store/vfq8l0m2qjwa9mdydz6gkgjjzjhdqbvr-radicle-node-basic-test \
  /nix/store/c5ylcdwyg3hz6l76d6r8j72zqf1y37rf-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517645-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/38qjvwyhqg706b0kg7giq67p3z0rfpmn-radicle-node-1.9.0-rc.2 \
  /nix/store/0w7f3csmd3acfplmnsihy96q2vl57j5c-radicle-node-basic-test \
  /nix/store/m5vjgsr01q4mf4a9rrkc34zkji35giwl-config-nix-unit
```
---
### `x86_64-linux`

  :x: 2 packages still failing to build (also failed on master):

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- tests.config-nix-unit

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- tests.config-nix-unit

  :grey_question: 2 packages not supported by the current system:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
