From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-ci-broker: 0.22.0 -> 0.23.0
Date: Tue, 25 Nov 2025 16:28:23 +0000
Message-ID: <464970.c3576508661@nixpkgs.nixlore.dev>
In-Reply-To: <464970@nixpkgs.nixlore.dev>
References: <464970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464970#issuecomment-3576508661
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464970 -a nixosTests.radicle-ci-broker`
Commit: [`6a1f58e6b3952f216a87a4083001cf6844e53a51`](https://github.com/NixOS/nixpkgs/commit/6a1f58e6b3952f216a87a4083001cf6844e53a51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a1f58e6b3952f216a87a4083001cf6844e53a51..pull/464970/head))
Merge: [`2d5482b9a0ab82b1ae8fc42acc530ea27356f8fd`](https://github.com/NixOS/nixpkgs/commit/2d5482b9a0ab82b1ae8fc42acc530ea27356f8fd)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19675896427

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464970-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7qczmg0ps17q51zrc1jsqif7ssq2dmq6-vm-test-run-radicle-ci-broker \
  /nix/store/fsxd2inpnjd89j7vinps10hmvp9wv7gk-radicle-ci-broker-0.23.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-464970-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4hwpv530nihqn3xa26yj8j6yn4jz0bp4-radicle-ci-broker-0.23.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464970-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mn01hrkr8b7w767s82x0kfa72iknq6qd-radicle-ci-broker-0.23.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-464970-aarch64-darwin \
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
