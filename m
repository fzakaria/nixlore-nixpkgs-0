From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-node-unstable: 1.8.0-rc.2 -> 1.8.0-rc.3
Date: Thu, 26 Mar 2026 11:48:06 +0000
Message-ID: <503710.c4133971556@nixpkgs.nixlore.dev>
In-Reply-To: <503710@nixpkgs.nixlore.dev>
References: <503710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503710#issuecomment-4133971556
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503710 -a radicle-node-unstable.tests`
Commit: [`fb7a7d7bddb0efddc7945ac0ba0732d5980a725e`](https://github.com/NixOS/nixpkgs/commit/fb7a7d7bddb0efddc7945ac0ba0732d5980a725e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fb7a7d7bddb0efddc7945ac0ba0732d5980a725e..pull/503710/head))
Merge: [`78206904d3358c8d8a2c5180596bf31b2872fe98`](https://github.com/NixOS/nixpkgs/commit/78206904d3358c8d8a2c5180596bf31b2872fe98)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23591890662

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503710-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7cfis4aidd5wq4cisb4ncdwkcf1njxns-radicle-node-1.8.0-rc.3 \
  /nix/store/2pxnva82qj2xf09lpphz2skczgdzh4df-radicle-node-basic-test \
  /nix/store/45fxgyggn1pvhv0v7gdbc3afp5wc1mzw-vm-test-run-radicle-ci-broker \
  /nix/store/xn3icbpfygz1jny1jn6646idhdwri6by-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503710-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gwwiha08b51r0n7lrlw9rknd9ny09x8q-radicle-node-1.8.0-rc.3 \
  /nix/store/sjwmmwvrxgkc01lpfvyiy45h4ylwjh96-radicle-node-basic-test
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503710-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pc87wbmjwl9bxrnj5hfr0vkkzddc1vj8-radicle-node-1.8.0-rc.3 \
  /nix/store/213mrpvvh783wdv9qxy29ha9j6i14b6r-radicle-node-basic-test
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
