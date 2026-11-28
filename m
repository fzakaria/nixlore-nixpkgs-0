From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Sat, 28 Nov 2026 21:48:11 +0000
Message-ID: <594673.c7246284288@nixpkgs.nixlore.dev>
In-Reply-To: <594673@nixpkgs.nixlore.dev>
References: <594673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594673#issuecomment-7246284288
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594673 --tests`
Commit: [`05ce38ab5313f8736159855a4d33c3dd168e07df`](https://github.com/NixOS/nixpkgs/commit/05ce38ab5313f8736159855a4d33c3dd168e07df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/05ce38ab5313f8736159855a4d33c3dd168e07df..pull/594673/head))
Merge: [`8fb6cae31baf1ebf22e642e9835973d16b72d71f`](https://github.com/NixOS/nixpkgs/commit/8fb6cae31baf1ebf22e642e9835973d16b72d71f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46192956425/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/75crlwqqnj4ar5qj21bm82cjha62b8bn-iocaine-3.6.0 \
  /nix/store/37zg4568yx8awmvq8lb2sv7bq3nk4dg5-nam-shub-of-enki-0-unstable-2026-11-13 \
  /nix/store/0ahrvxr6rkf678nyrc8c4pfwf52w12da-vm-test-run-iocaine
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cqicgphy5kvr52is4ijfahginvsj429j-iocaine-3.6.0 \
  /nix/store/0kpfs1dks19m7i6wff6gshw81nqda900-nam-shub-of-enki-0-unstable-2026-11-13
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- iocaine.tests.iocaine
:white_check_mark: 2 packages built:

- iocaine
- nam-shub-of-enki

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- iocaine
- nam-shub-of-enki
:grey_question: 1 package not supported on this runner:

- iocaine.tests.iocaine
