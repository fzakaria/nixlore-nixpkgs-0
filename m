From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] radicle-explorer: decouple src from radicle-httpd; radicle-httpd: 0.25.0 -> 0.26.0
Date: Mon, 20 Jul 2026 13:50:56 +0000
Message-ID: <543853.c5023002370@nixpkgs.nixlore.dev>
In-Reply-To: <543853@nixpkgs.nixlore.dev>
References: <543853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543853#issuecomment-5023002370
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 543853 -a radicle-httpd.tests`
Commit: [`583b80fcba08ee5314ae8178c9d611a5dd053790`](https://github.com/NixOS/nixpkgs/commit/583b80fcba08ee5314ae8178c9d611a5dd053790) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/583b80fcba08ee5314ae8178c9d611a5dd053790..pull/543853/head))
Merge: [`7754097be33a9db6df2160f91828090163ef1895`](https://github.com/NixOS/nixpkgs/commit/7754097be33a9db6df2160f91828090163ef1895)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29746961204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/5h1dkikymm5p4vgj6xxl0r9di7g92r4q-vm-test-run-radicle \
  /nix/store/i85625j10nbcd1dm20g0357ybl3ld5wq-radicle-httpd-0.26.0 \
  /nix/store/16wlp947lprjf7rinyaivyqnj9kbz0c3-radicle-explorer-0-unstable-2026-07-16
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/fg9l4fj67id5cjz5nqa19kpi7zq6cjqd-radicle-explorer-0-unstable-2026-07-16 \
  /nix/store/61z1xdj3w7932a33njk5gj1p76a0xv0b-radicle-httpd-0.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/bxakmns9dbirbha9nkkfgqs0g5c700y4-radicle-explorer-0-unstable-2026-07-16 \
  /nix/store/c9sgdmbmff753yn4hx17qky96jjfnfma-radicle-httpd-0.26.0
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- radicle-explorer
- radicle-httpd
- radicle-httpd.tests.radicle

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-explorer
- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
