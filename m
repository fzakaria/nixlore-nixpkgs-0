From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] olivetin-3k: 3000.18.1 -> 3000.19.0
Date: Tue, 18 Aug 2026 16:02:19 +0000
Message-ID: <553980.c5330805261@nixpkgs.nixlore.dev>
In-Reply-To: <553980@nixpkgs.nixlore.dev>
References: <553980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553980#issuecomment-5330805261
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bd2d06d`](https://github.com/Defelo/nixpkgs-review-gha/commit/bd2d06d78f6a1790856113f9a3b93cb76e39dc76))

Command: `nixpkgs-review pr 553980 -a olivetin-3k.tests`
Commit: [`e65d525ba247e427b0d0c6694013d8660b50b397`](https://github.com/NixOS/nixpkgs/commit/e65d525ba247e427b0d0c6694013d8660b50b397) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e65d525ba247e427b0d0c6694013d8660b50b397..pull/553980/head))
Merge: [`c9605635b5ad9b49e917f806b59b01ec60b9a52f`](https://github.com/NixOS/nixpkgs/commit/c9605635b5ad9b49e917f806b59b01ec60b9a52f)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/32157411704/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dhp88xv49jy6c58nc0ggb2q1l6iikj57-olivetin-3000.19.0 \
  /nix/store/x6ymlschcp9fflqhvrzv1r37g4f1digp-vm-test-run-olivetin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/myfx089fzyyjb12xxlykgzscwgpf3p4h-olivetin-3000.19.0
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
