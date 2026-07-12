From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] privatebin: 2.0.4 -> 2.0.5
Date: Sun, 12 Jul 2026 20:53:01 +0000
Message-ID: <541152.c4952731965@nixpkgs.nixlore.dev>
In-Reply-To: <541152@nixpkgs.nixlore.dev>
References: <541152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541152#issuecomment-4952731965
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 541152 -a privatebin.tests`
Commit: [`30f2fa0ce11e48b79815b75b7591b1f484c5ca3e`](https://github.com/NixOS/nixpkgs/commit/30f2fa0ce11e48b79815b75b7591b1f484c5ca3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30f2fa0ce11e48b79815b75b7591b1f484c5ca3e..pull/541152/head))
Merge: [`305b2ed53fab21c39df236bb364009740e54fb43`](https://github.com/NixOS/nixpkgs/commit/305b2ed53fab21c39df236bb364009740e54fb43)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29208455786/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6j3v20kl24700zsfszsmnd5fs7l1pkcn-privatebin-2.0.5 \
  /nix/store/3h766wab5vnw1lnyp1pg0pm84hps4ll5-vm-test-run-privatebin
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g6ygxaq7308wrp1iplkr3yskj79ljfdf-privatebin-2.0.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qk9qdwzvgbna0c3flg3a35y5ar36jrdb-privatebin-2.0.5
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
:grey_question: 1 package not supported on this runner:

- privatebin.tests

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- privatebin
:grey_question: 1 package not supported on this runner:

- privatebin.tests
