From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] radicle-ci-broker: 0.22.0 -> 0.23.0
Date: Thu, 27 Nov 2025 09:31:09 +0000
Message-ID: <465539.c3584926520@nixpkgs.nixlore.dev>
In-Reply-To: <465539@nixpkgs.nixlore.dev>
References: <465539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465539#issuecomment-3584926520
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 465539 -a nixosTests.radicle-ci-broker`
Commit: [`77d8b02d77a31c35d77d6a6f5259adf0ae3b1033`](https://github.com/NixOS/nixpkgs/commit/77d8b02d77a31c35d77d6a6f5259adf0ae3b1033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77d8b02d77a31c35d77d6a6f5259adf0ae3b1033..pull/465539/head))
Merge: [`c3f2c6f2b476ad7617da39b294ca3cb2e87a0669`](https://github.com/NixOS/nixpkgs/commit/c3f2c6f2b476ad7617da39b294ca3cb2e87a0669)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19731238906

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465539-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f5i5bvdgjd2c4pvpjq6i8z7rzwxfl666-vm-test-run-radicle-ci-broker \
  /nix/store/fsxd2inpnjd89j7vinps10hmvp9wv7gk-radicle-ci-broker-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-465539-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4hwpv530nihqn3xa26yj8j6yn4jz0bp4-radicle-ci-broker-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465539-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mn01hrkr8b7w767s82x0kfa72iknq6qd-radicle-ci-broker-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-465539-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/76wifqkkr21r4b9d4lidi8b84nnvx8nz-radicle-ci-broker-0.23.0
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

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle-ci-broker

---
### `x86_64-darwin` (sandbox = relaxed)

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
