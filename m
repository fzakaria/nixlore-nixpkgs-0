From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [Backport release-26.11] iocaine: 3.5.1 -> 3.6.0; nam-shub-of-enki: 0-unstable-2026-08-16 -> 0-unstable-2026-11-13
Date: Mon, 30 Nov 2026 10:57:14 +0000
Message-ID: <595508.c7276315613@nixpkgs.nixlore.dev>
In-Reply-To: <595508@nixpkgs.nixlore.dev>
References: <595508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595508#issuecomment-7276315613
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 595508 --tests`
Commit: [`d2f5bd7a521986be5ca5d16e58d856bb86316be9`](https://github.com/NixOS/nixpkgs/commit/d2f5bd7a521986be5ca5d16e58d856bb86316be9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d2f5bd7a521986be5ca5d16e58d856bb86316be9..pull/595508/head))
Merge: [`53e36309cce2edbb4ed4073e37a4273edf5b83a2`](https://github.com/NixOS/nixpkgs/commit/53e36309cce2edbb4ed4073e37a4273edf5b83a2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46403673271/attempts/1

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
  /nix/store/kxfgs7v3sjzmnfxb46yazwjx65yb2v5n-nam-shub-of-enki-0-unstable-2026-11-13 \
  /nix/store/pzqbdnpphvj94km9j8f82fdrmm93c38q-vm-test-run-iocaine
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
  /nix/store/7mvf51q3k3kx3sadsl67dv34hp8mxv8v-nam-shub-of-enki-0-unstable-2026-11-13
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

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
