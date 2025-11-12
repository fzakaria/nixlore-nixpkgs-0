From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 2.0.2 -> 2.0.3
Date: Wed, 12 Nov 2025 10:45:04 +0000
Message-ID: <460884.c3521281712@nixpkgs.nixlore.dev>
In-Reply-To: <460884@nixpkgs.nixlore.dev>
References: <460884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460884#issuecomment-3521281712
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460884 -a privatebin.tests`
Commit: [`a7edae6757b2140e08924ea727f3445f82384b48`](https://github.com/NixOS/nixpkgs/commit/a7edae6757b2140e08924ea727f3445f82384b48) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7edae6757b2140e08924ea727f3445f82384b48..pull/460884/head))
Merge: [`a622b5484381c5e7fc6f02cc52e2b8ab28cda1a8`](https://github.com/NixOS/nixpkgs/commit/a622b5484381c5e7fc6f02cc52e2b8ab28cda1a8)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19294409916

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460884-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0065bd1wj8s9r4xjw6xwixh86k5fpf1q-privatebin-2.0.3 \
  /nix/store/vj0zn7m1ifadnl41wf1b51b56shfybrb-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460884-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/2w9z1g28lc7msxms6w73d1wr9g8agqzw-privatebin-2.0.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460884-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q9697zdipirfv3aqacmqy18vj3jyp058-privatebin-2.0.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460884-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/k471l7hlxwa15pbg8ivpixlvdaz1y3q8-privatebin-2.0.3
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
