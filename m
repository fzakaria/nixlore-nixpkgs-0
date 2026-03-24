From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.26.0 -> 0.27.0
Date: Tue, 24 Mar 2026 08:07:43 +0000
Message-ID: <502955.c4116181130@nixpkgs.nixlore.dev>
In-Reply-To: <502955@nixpkgs.nixlore.dev>
References: <502955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502955#issuecomment-4116181130
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502955 -a nixosTests.radicle-ci-broker`
Commit: [`520455ec79a1db967c918c062fcd56f840c4da0d`](https://github.com/NixOS/nixpkgs/commit/520455ec79a1db967c918c062fcd56f840c4da0d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/520455ec79a1db967c918c062fcd56f840c4da0d..pull/502955/head))
Merge: [`e481cf405cd7376967be6495d002516e5bcce5ae`](https://github.com/NixOS/nixpkgs/commit/e481cf405cd7376967be6495d002516e5bcce5ae)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23478709002

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502955-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ia6wcv1c8b9anhfrwa998pvxh42vkr0a-radicle-ci-broker-0.27.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502955-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7q3rpmkrsz4xwj4dc7achmzva6qim3d8-radicle-ci-broker-0.27.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502955-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fg2c5iai5635ld6b5xai4a5nbx7h1xn-radicle-ci-broker-0.27.0
```
---
### `x86_64-linux`

  :x: 1 package still failing to build (also failed on master):

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-ci-broker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
