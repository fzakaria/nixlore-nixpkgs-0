From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-ci-broker: 0.30.0 -> 0.31.0
Date: Wed, 12 Aug 2026 22:10:01 +0000
Message-ID: <552045.c5273362062@nixpkgs.nixlore.dev>
In-Reply-To: <552045@nixpkgs.nixlore.dev>
References: <552045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552045#issuecomment-5273362062
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`137d82d`](https://github.com/Defelo/nixpkgs-review-gha/commit/137d82d448d414471076136a1b023117b7330f17))

Command: `nixpkgs-review pr 552045 -a radicle-ci-broker.tests`
Commit: [`6e4091a3b67b87bf5d7590744105d3585e981589`](https://github.com/NixOS/nixpkgs/commit/6e4091a3b67b87bf5d7590744105d3585e981589) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e4091a3b67b87bf5d7590744105d3585e981589..pull/552045/head))
Merge: [`b161ddad1931d75e65b231a00b5f3e4883d5e82d`](https://github.com/NixOS/nixpkgs/commit/b161ddad1931d75e65b231a00b5f3e4883d5e82d)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31644587539/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pldxhvr736q802vvw8vwvd56zmsv4ld5-radicle-ci-broker-0.31.0 \
  /nix/store/hzyqm7mqa250jhi0sazsw0zblw7d9jqq-vm-test-run-radicle-ci-broker
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p371y3qlnqpfnsjsr93pxv7i5i5z7xa0-radicle-ci-broker-0.31.0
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
