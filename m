From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 2.0.0 -> 2.0.1
Date: Sun, 12 Oct 2025 22:24:43 +0000
Message-ID: <451393.c3395420991@nixpkgs.nixlore.dev>
In-Reply-To: <451393@nixpkgs.nixlore.dev>
References: <451393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451393#issuecomment-3395420991
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451393 -a privatebin.tests`
Commit: [`20f1ee7cd9f69e08466892ea50bdb863d34fd6bd`](https://github.com/NixOS/nixpkgs/commit/20f1ee7cd9f69e08466892ea50bdb863d34fd6bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20f1ee7cd9f69e08466892ea50bdb863d34fd6bd..pull/451393/head))
Merge: [`d750673f05a54a5d98aab2d8ad0fbce29193181b`](https://github.com/NixOS/nixpkgs/commit/d750673f05a54a5d98aab2d8ad0fbce29193181b)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/18449336828

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451393-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j08kgia14qqk9zvyz5hwc7jfjh2gxvqs-privatebin-2.0.1 \
  /nix/store/14dhvcbxjv4rf6wfmz4kn6bll0yknacp-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-451393-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/p9igpgc4miil7qwin5dsvq8qhdg9j7xb-privatebin-2.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451393-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fyn0yf65yhf2vr2pn5lcnirx55bljpvi-privatebin-2.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-451393-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/x68sbz9k93vbzywpgrgpdicjz0xzqgms-privatebin-2.0.1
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
