From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glitchtip: 6.1.8 -> 6.2.0
Date: Tue, 30 Jun 2026 22:37:43 +0000
Message-ID: <537198.c4848474942@nixpkgs.nixlore.dev>
In-Reply-To: <537198@nixpkgs.nixlore.dev>
References: <537198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537198#issuecomment-4848474942
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7efbcc9`](https://github.com/Defelo/nixpkgs-review-gha/commit/7efbcc95566497119992dc4dfd1df86c041d2a01))

Command: `nixpkgs-review pr 537198 -a glitchtip.tests`
Commit: [`01b747c5ad3d0ccf55a604bc4d8c1d03fda21542`](https://github.com/NixOS/nixpkgs/commit/01b747c5ad3d0ccf55a604bc4d8c1d03fda21542) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01b747c5ad3d0ccf55a604bc4d8c1d03fda21542..pull/537198/head))
Merge: [`a27095e2e0f8446351034b69bcd43a8013e1b097`](https://github.com/NixOS/nixpkgs/commit/a27095e2e0f8446351034b69bcd43a8013e1b097)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28479778095/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iy15mxhjb48g6h9l4z73swry6xpxh2vm-glitchtip-6.2.0 \
  /nix/store/src5mzvm3sxnnacmi92vc1nxdrqr71bw-vm-test-run-glitchtip
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/mmrr50g5d2m9xiryx115v645cm789djj-glitchtip-6.2.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- glitchtip
- glitchtip.tests.glitchtip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- glitchtip
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- glitchtip.tests.glitchtip
