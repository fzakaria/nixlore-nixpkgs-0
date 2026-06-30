From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.28.1 -> 0.29.0
Date: Tue, 30 Jun 2026 22:43:08 +0000
Message-ID: <537194.c4848501601@nixpkgs.nixlore.dev>
In-Reply-To: <537194@nixpkgs.nixlore.dev>
References: <537194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537194#issuecomment-4848501601
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`963e273`](https://github.com/Defelo/nixpkgs-review-gha/commit/963e273247efe51d5d93875f68fc9a3ec8640666))

Command: `nixpkgs-review pr 537194 -a radicle-ci-broker.tests`
Commit: [`78c7213fe44b1db49ea2d772b80b3f8cddf42edf`](https://github.com/NixOS/nixpkgs/commit/78c7213fe44b1db49ea2d772b80b3f8cddf42edf) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78c7213fe44b1db49ea2d772b80b3f8cddf42edf..pull/537194/head))
Merge: [`3a14488de8b647bf982f4f7299a0d361794f2d41`](https://github.com/NixOS/nixpkgs/commit/3a14488de8b647bf982f4f7299a0d361794f2d41)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28480396468/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wa7gfn92v9qvr9wysgi2qm3lh1a93vaz-radicle-ci-broker-0.29.0 \
  /nix/store/nhl8rknrs8sd5bl5kh96ph6x3r3700dy-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vfc1r9gnfpf8c1pwi2c6c9v7sgrhvpxb-radicle-ci-broker-0.29.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/gvvyzpkzl7vcrd1aq1kyb9v70f2zdnda-radicle-ci-broker-0.29.0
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
