From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] zipline: 4.6.4 -> 4.6.5
Date: Wed, 05 Aug 2026 18:53:04 +0000
Message-ID: <549627.c5196001725@nixpkgs.nixlore.dev>
In-Reply-To: <549627@nixpkgs.nixlore.dev>
References: <549627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549627#issuecomment-5196001725
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dbaa56f`](https://github.com/Defelo/nixpkgs-review-gha/commit/dbaa56fa0dbcda75a707627de7585c08e329f9c9))

Command: `nixpkgs-review pr 549627 -a zipline.tests`
Commit: [`b1507c0c40b1940951963614a9d0c2c262de59de`](https://github.com/NixOS/nixpkgs/commit/b1507c0c40b1940951963614a9d0c2c262de59de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1507c0c40b1940951963614a9d0c2c262de59de..pull/549627/head))
Merge: [`c85baa83b530159eb0d28108292198b3b0e071a3`](https://github.com/NixOS/nixpkgs/commit/c85baa83b530159eb0d28108292198b3b0e071a3)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/31035889336/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1m1762b6lbayx0mqszkcxzb0jmnnd6b7-zipline-4.6.5 \
  /nix/store/hj7pbm1qp2z52i9d1dl17g12qaci5mff-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/cs8f3gd827s5jb356aar881rmflg7qr7-zipline-4.6.5
```
---
### `x86_64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`
:fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test
:white_check_mark: 1 package built:

- zipline
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline

---
### `aarch64-darwin` (sandbox = relaxed)
:grey_question: 1 package not supported on this runner:

- zipline.tests.zipline
