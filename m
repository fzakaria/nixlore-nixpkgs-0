From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [25.05] radicle-node: 1.2.0 -> 1.3.0
Date: Fri, 15 Aug 2025 00:10:54 +0000
Message-ID: <433840.c3190252598@nixpkgs.nixlore.dev>
In-Reply-To: <433840@nixpkgs.nixlore.dev>
References: <433840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433840#issuecomment-3190252598
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433840 -a nixosTests.radicle`
Commit: [`d62d8d54fa3e6a0a26ff0642f91c0cad2d222330`](https://github.com/NixOS/nixpkgs/commit/d62d8d54fa3e6a0a26ff0642f91c0cad2d222330) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d62d8d54fa3e6a0a26ff0642f91c0cad2d222330..pull/433840/head))
Merge: [`2eac60d7b05057b87295a12b16b25c4aaf2f1e73`](https://github.com/NixOS/nixpkgs/commit/2eac60d7b05057b87295a12b16b25c4aaf2f1e73)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16979359556

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433840-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mrip3kcsqmqh1qjjq526pzkk1vfsjzdp-vm-test-run-radicle \
  /nix/store/ygr5ji1k6li18l9im018fnrg42ccrj9z-radicle-node-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433840-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7hi0s7mzbmxsihrs7bd4njrb33jg9bp0-radicle-node-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433840-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9bv7knalldyil5bcsihdzwfc6kjii7gs-radicle-node-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle

  :white_check_mark: 1 package built:

- radicle-node

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle
