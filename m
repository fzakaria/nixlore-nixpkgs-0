From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: improve reproducibility of gen derivation
Date: Mon, 01 Sep 2025 22:41:30 +0000
Message-ID: <439358.c3243342356@nixpkgs.nixlore.dev>
In-Reply-To: <439358@nixpkgs.nixlore.dev>
References: <439358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439358#issuecomment-3243342356
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439358 -a olivetin.tests`
Commit: [`af19e32b78fd370e9c7196e2c86717842084a7df`](https://github.com/NixOS/nixpkgs/commit/af19e32b78fd370e9c7196e2c86717842084a7df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af19e32b78fd370e9c7196e2c86717842084a7df..pull/439358/head))
Merge: [`4cd788c3fc48b163f395d4bf79607779cba32993`](https://github.com/NixOS/nixpkgs/commit/4cd788c3fc48b163f395d4bf79607779cba32993)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17388214883

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439358-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1fxb3n48s3q1ph4clvcis05x602kdjaa-olivetin-2025.7.29 \
  /nix/store/k4hffckd1dycxppx7ij2x3vhvwrawixy-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-439358-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k1qvrmrnlav3xg6zigd8qhiy5x51w6kg-olivetin-2025.7.29
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439358-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/wn9ayb4qv3azadal5dqgx4c5xlna7hqg-olivetin-2025.7.29
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-439358-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/prv307nc6zddjl19ljgsxybhyvppby07-olivetin-2025.7.29
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- olivetin
- olivetin.tests.olivetin

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
