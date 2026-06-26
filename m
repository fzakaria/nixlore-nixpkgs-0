From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] olivetin-3k: 3000.14.0 -> 3000.15.0
Date: Fri, 26 Jun 2026 14:05:00 +0000
Message-ID: <535563.c4810296561@nixpkgs.nixlore.dev>
In-Reply-To: <535563@nixpkgs.nixlore.dev>
References: <535563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535563#issuecomment-4810296561
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`89b1b28`](https://github.com/Defelo/nixpkgs-review-gha/commit/89b1b282b31de0dd9308f49b104cc70b30d0a4de))

Command: `nixpkgs-review pr 535563 -a olivetin-3k.tests`
Commit: [`cae468b6e989d195e4bfe40be210b4ba5bd7501e`](https://github.com/NixOS/nixpkgs/commit/cae468b6e989d195e4bfe40be210b4ba5bd7501e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cae468b6e989d195e4bfe40be210b4ba5bd7501e..pull/535563/head))
Merge: [`6397c5ca63da2d33e1a92d211d309901d640fafd`](https://github.com/NixOS/nixpkgs/commit/6397c5ca63da2d33e1a92d211d309901d640fafd)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/28242792058/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7fhdg5qp931qffda8xxzzzr3az77mh7z-olivetin-3000.15.0 \
  /nix/store/3mp3lkh99r5gliy6bzjippdvjn1p4b14-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/3pnnc1lazfqmr3wgfcpvfcvsnh4iihwq-olivetin-3000.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/xnb7pmzhqyykyksxdx9ml12iqda2dv12-olivetin-3000.15.0
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- olivetin-3k
- olivetin-3k.tests.olivetin

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- olivetin-3k
:grey_question: 1 package not supported on this runner:

- olivetin-3k.tests.olivetin
