From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.29.0 -> 0.30.0
Date: Thu, 09 Jul 2026 15:57:29 +0000
Message-ID: <540038.c4927061783@nixpkgs.nixlore.dev>
In-Reply-To: <540038@nixpkgs.nixlore.dev>
References: <540038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540038#issuecomment-4927061783
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 540038 -a radicle-ci-broker.tests`
Commit: [`7c640aaf5c949e6dc917f02c84c27591e7e753be`](https://github.com/NixOS/nixpkgs/commit/7c640aaf5c949e6dc917f02c84c27591e7e753be) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c640aaf5c949e6dc917f02c84c27591e7e753be..pull/540038/head))
Merge: [`e7a266567067bbdf27645195f62de21f6793628d`](https://github.com/NixOS/nixpkgs/commit/e7a266567067bbdf27645195f62de21f6793628d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29030414515/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m7vkjsjlnnap3dm0ajmc98w0ry511way-radicle-ci-broker-0.30.0 \
  /nix/store/mrjkdzkdwsc6w057c768aa6q5ya8iabx-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kjjirclqcpm8465hhqacq7cpws2kdmaz-radicle-ci-broker-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/99aq0ks2xwgm3rcagvfzcazwyyfr5j5l-radicle-ci-broker-0.30.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- radicle-ci-broker
- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-ci-broker
:grey_question: 1 package not supported on this runner:

- radicle-ci-broker.tests.radicle-ci-broker
