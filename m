From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-ci-broker: 0.28.0 -> 0.28.1
Date: Tue, 02 Jun 2026 12:59:16 +0000
Message-ID: <527126.c4602616007@nixpkgs.nixlore.dev>
In-Reply-To: <527126@nixpkgs.nixlore.dev>
References: <527126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527126#issuecomment-4602616007
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`f14a0cd`](https://github.com/Defelo/nixpkgs-review-gha/commit/f14a0cd3c4add9b58550ce78a172ee2a79ec414b))

Command: `nixpkgs-review pr 527126 -a nixosTests.radicle-ci-broker`
Commit: [`eb412eeb5c7cd1561ee943c9ab2c6e23066f925d`](https://github.com/NixOS/nixpkgs/commit/eb412eeb5c7cd1561ee943c9ab2c6e23066f925d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb412eeb5c7cd1561ee943c9ab2c6e23066f925d..pull/527126/head))
Merge: [`8c7aac0cd57f8825b5caf534cca206968f12f38f`](https://github.com/NixOS/nixpkgs/commit/8c7aac0cd57f8825b5caf534cca206968f12f38f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/26820956217

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/r1akgarxqrlj7m10wvqc8wmz3dxqnpiw-radicle-ci-broker-0.28.1 \
  /nix/store/ii3k9sphh2nf8rfq4dlxb3a3fjz6psa8-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6sffjyqwfc2m4z5vmya7rvvw5859wd97-radicle-ci-broker-0.28.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b31bzagwkkb07cdaqdbnz71q9zjhz9gl-radicle-ci-broker-0.28.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-ci-broker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported on this runner:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-ci-broker

  :grey_question: 1 package not supported on this runner:

- nixosTests.radicle-ci-broker
