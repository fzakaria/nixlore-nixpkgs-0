From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-native-ci: 0.12.0 -> 0.13.0
Date: Fri, 06 Mar 2026 11:43:28 +0000
Message-ID: <497179.c4011259291@nixpkgs.nixlore.dev>
In-Reply-To: <497179@nixpkgs.nixlore.dev>
References: <497179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497179#issuecomment-4011259291
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497179 -a nixosTests.radicle-ci-broker`
Commit: [`c586c75015ced2b83d17e552bcbcb6af3286939a`](https://github.com/NixOS/nixpkgs/commit/c586c75015ced2b83d17e552bcbcb6af3286939a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c586c75015ced2b83d17e552bcbcb6af3286939a..pull/497179/head))
Merge: [`5f9e3031ff11e377a6bde249dc1a786dbb808b9a`](https://github.com/NixOS/nixpkgs/commit/5f9e3031ff11e377a6bde249dc1a786dbb808b9a)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22761148846

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497179-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9gp6mnycvpijs37k3kal3j7zvg9vawgz-vm-test-run-radicle-ci-broker \
  /nix/store/yr4aq9bvqxlgfpmmvlfxiyshxfskv8dk-radicle-native-ci-0.13.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497179-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bpj051w7pjvlmywdimm9acqcrqy14jq9-radicle-native-ci-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497179-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mw9ycknaq9zvv7ml2z3r0vq35sw8mg9k-radicle-native-ci-0.13.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle-ci-broker

  :white_check_mark: 1 package built:

- radicle-native-ci

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- radicle-native-ci

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker
