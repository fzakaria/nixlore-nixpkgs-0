From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] olivetin: 2025.11.06 -> 2025.11.11
Date: Sun, 16 Nov 2025 12:28:15 +0000
Message-ID: <462107.c3538701498@nixpkgs.nixlore.dev>
In-Reply-To: <462107@nixpkgs.nixlore.dev>
References: <462107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462107#issuecomment-3538701498
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 462107 -a olivetin.tests`
Commit: [`6a7d76f7822fa785d2bf048e8993b020d75af8b1`](https://github.com/NixOS/nixpkgs/commit/6a7d76f7822fa785d2bf048e8993b020d75af8b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6a7d76f7822fa785d2bf048e8993b020d75af8b1..pull/462107/head))
Merge: [`2d4ef7a1638f64aa62ca9e3e99136495ec444824`](https://github.com/NixOS/nixpkgs/commit/2d4ef7a1638f64aa62ca9e3e99136495ec444824)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19405196509

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462107-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ddivfpy8692xii52sajwpy8al9amzjj4-olivetin-2025.11.11 \
  /nix/store/sp1ppi3c7gsi8qf1w3vgzh8ikbm2apmb-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-462107-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/px25q73b5cgif890bdcmmv1xz1wpzpql-olivetin-2025.11.11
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

  :x: 1 package failed to build:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- olivetin

  :grey_question: 1 package not supported by the current system:

- olivetin.tests.olivetin
