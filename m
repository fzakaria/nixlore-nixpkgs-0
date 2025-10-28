From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 2.0.1 -> 2.0.2
Date: Tue, 28 Oct 2025 20:52:13 +0000
Message-ID: <456579.c3458438601@nixpkgs.nixlore.dev>
In-Reply-To: <456579@nixpkgs.nixlore.dev>
References: <456579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456579#issuecomment-3458438601
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456579 -a privatebin.tests`
Commit: [`f5a9262cfdde377014915514bdd3e77b0d1925f8`](https://github.com/NixOS/nixpkgs/commit/f5a9262cfdde377014915514bdd3e77b0d1925f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5a9262cfdde377014915514bdd3e77b0d1925f8..pull/456579/head))
Merge: [`8d642c735a8d141c81cc371a7c1f5d02e25d53a1`](https://github.com/NixOS/nixpkgs/commit/8d642c735a8d141c81cc371a7c1f5d02e25d53a1)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18888393225

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456579-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/f5dyzg0np3ssk0wpl7b2sc1r3b1n2d3l-privatebin-2.0.2 \
  /nix/store/iv3q6zkg7wd2cccqv1zli0c8agxpf2nl-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456579-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/34rkfi6ghyv2k4lc7w5000q8crpl6app-privatebin-2.0.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456579-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9ppagw3ygxmfgrklmxdvy3f2zr547p9n-privatebin-2.0.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456579-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/8c65mzq2nyvb7x1p6xvj157l7wvqzwiy-privatebin-2.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- privatebin
- privatebin.tests

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- privatebin

  :grey_question: 1 package not supported by the current system:

- privatebin.tests

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

  :grey_question: 1 package not supported by the current system:

- privatebin.tests

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- privatebin

  :grey_question: 1 package not supported by the current system:

- privatebin.tests
