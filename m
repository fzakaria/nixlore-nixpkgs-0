From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] radicle-job: 0.5.1 -> 0.5.2, fetch from seed.radicle.xyz
Date: Wed, 25 Mar 2026 11:01:30 +0000
Message-ID: <503325.c4125624811@nixpkgs.nixlore.dev>
In-Reply-To: <503325@nixpkgs.nixlore.dev>
References: <503325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503325#issuecomment-4125624811
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503325 -a nixosTests.radicle-ci-broker`
Commit: [`40cb351b4fed57c64df2e35d2c768345f6d17778`](https://github.com/NixOS/nixpkgs/commit/40cb351b4fed57c64df2e35d2c768345f6d17778) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/40cb351b4fed57c64df2e35d2c768345f6d17778..pull/503325/head))
Merge: [`1689b7c64b2befbe4559e1305d71f7dd8f31e6df`](https://github.com/NixOS/nixpkgs/commit/1689b7c64b2befbe4559e1305d71f7dd8f31e6df)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/23537313110

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503325-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/s65p4xfd1ahj874d4dsbz6xb7r7av4vn-vm-test-run-radicle-ci-broker \
  /nix/store/mr2nc5nbpk746vdbw6gr5wgqphk8xg48-radicle-job-0.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503325-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8b4lqr3jglzxzbqgz8gxdmx04m0b719x-radicle-job-0.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503325-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/76ri0vx5s06r2slfb1cq2fj65hw83kg4-radicle-job-0.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-job

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-job

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
