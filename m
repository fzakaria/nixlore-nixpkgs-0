From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iocaine: 3.5.1 -> 3.6.0
Date: Sat, 28 Nov 2026 19:15:40 +0000
Message-ID: <594543.c7244411226@nixpkgs.nixlore.dev>
In-Reply-To: <594543@nixpkgs.nixlore.dev>
References: <594543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594543#issuecomment-7244411226
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594543 --tests`
Commit: [`98354a63174fea67ce733f0c63ef6482e80e2e3f`](https://github.com/NixOS/nixpkgs/commit/98354a63174fea67ce733f0c63ef6482e80e2e3f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98354a63174fea67ce733f0c63ef6482e80e2e3f..pull/594543/head))
Merge: [`3d5753757f76d2e56c669b15bad40c34255d9e1f`](https://github.com/NixOS/nixpkgs/commit/3d5753757f76d2e56c669b15bad40c34255d9e1f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46178814163/attempts/1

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
  /nix/store/cqicgphy5kvr52is4ijfahginvsj429j-iocaine-3.6.0
```
---
### `x86_64-linux`
:x: 1 package failed to build:

- nam-shub-of-enki
:white_check_mark: 1 test built:

- iocaine.tests.iocaine
:white_check_mark: 1 package built:

- iocaine

---
### `aarch64-linux`
:x: 1 package failed to build:

- nam-shub-of-enki
:white_check_mark: 1 package built:

- iocaine
:grey_question: 1 package not supported on this runner:

- iocaine.tests.iocaine
