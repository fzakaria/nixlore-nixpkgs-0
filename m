From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] echoip: 0-unstable-2026-02-14 -> 0-unstable-2026-02-17
Date: Sun, 22 Feb 2026 14:35:28 +0000
Message-ID: <493043.c3941070574@nixpkgs.nixlore.dev>
In-Reply-To: <493043@nixpkgs.nixlore.dev>
References: <493043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493043#issuecomment-3941070574
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493043 -a echoip.tests`
Commit: [`ca816caab4db79539eff32a41e0bafbe90897f89`](https://github.com/NixOS/nixpkgs/commit/ca816caab4db79539eff32a41e0bafbe90897f89) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca816caab4db79539eff32a41e0bafbe90897f89..pull/493043/head))
Merge: [`cca63f88d47274d033cd0dd7c8a74ed2f8cb7b00`](https://github.com/NixOS/nixpkgs/commit/cca63f88d47274d033cd0dd7c8a74ed2f8cb7b00)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/22279026535

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493043-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/08g79h0gqjxv2ikr5hs9d65h01r08253-echoip-0-unstable-2026-02-17 \
  /nix/store/ym2zh5nmqarraqic97hkmcdz2x4b0n2x-vm-test-run-echoip
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493043-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/67qxyjj9pfd92vv701vmz2idwrpa8vxa-echoip-0-unstable-2026-02-17
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- echoip
- echoip.tests.echoip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- echoip

  :grey_question: 1 package not supported by the current system:

- echoip.tests.echoip
