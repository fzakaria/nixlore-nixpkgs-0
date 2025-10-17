From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] zipline: 4.3.1 -> 4.3.2
Date: Fri, 17 Oct 2025 16:21:53 +0000
Message-ID: <452956.c3416245784@nixpkgs.nixlore.dev>
In-Reply-To: <452956@nixpkgs.nixlore.dev>
References: <452956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452956#issuecomment-3416245784
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 452956 -a zipline.tests`
Commit: [`cb9ffce68347f03ce9a1375655a5cbdff2f662a8`](https://github.com/NixOS/nixpkgs/commit/cb9ffce68347f03ce9a1375655a5cbdff2f662a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cb9ffce68347f03ce9a1375655a5cbdff2f662a8..pull/452956/head))
Merge: [`3fb07f22000d2dd8e74f41dbc66c84797629dc50`](https://github.com/NixOS/nixpkgs/commit/3fb07f22000d2dd8e74f41dbc66c84797629dc50)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18598352268

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452956-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0pybvkjym1vrwfl4n7hkg14x2pwdlr15-zipline-4.3.2 \
  /nix/store/dkqvx2dadrxlrz443h9f1ap5i2151ifd-vm-test-run-zipline
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-452956-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/573839yvd5wijgrmv2cl02nqrxbgc9zb-zipline-4.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zipline
- zipline.tests.zipline

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- zipline

  :grey_question: 1 package not supported by the current system:

- zipline.tests.zipline

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
