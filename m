From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dua: 2.45.0 -> 2.45.1
Date: Thu, 01 Oct 2026 10:36:07 +0000
Message-ID: <568841.c5929632466@nixpkgs.nixlore.dev>
In-Reply-To: <568841@nixpkgs.nixlore.dev>
References: <568841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568841#issuecomment-5929632466
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`139e4f4`](https://github.com/Defelo/nixpkgs-review-gha/commit/139e4f486626410a9651e9ad8cff877f4b5515b8))

Command: `nixpkgs-review pr 568841 --tests`
Commit: [`c0dae29e282d22e5ba689eb65723dbd0b2b2d673`](https://github.com/NixOS/nixpkgs/commit/c0dae29e282d22e5ba689eb65723dbd0b2b2d673) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c0dae29e282d22e5ba689eb65723dbd0b2b2d673..pull/568841/head))
Merge: [`bd594bb0aac583ce3312ee203d86c019ebcb5d6e`](https://github.com/NixOS/nixpkgs/commit/bd594bb0aac583ce3312ee203d86c019ebcb5d6e)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36849071787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/av9yjpyc5k3c6zsaiwy1s3axlb7nkr7c-dua-2.45.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/qhkqxwj7l47j45x103zjqnrn2mvz3sk4-dua-2.45.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/j9lvbk22ird4bc5ig4djxqkwwbvb1ypq-dua-2.45.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dua

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dua
