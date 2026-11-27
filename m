From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rad-key: 0.2.2 -> 0.3.0
Date: Fri, 27 Nov 2026 15:16:01 +0000
Message-ID: <594218.c7221842242@nixpkgs.nixlore.dev>
In-Reply-To: <594218@nixpkgs.nixlore.dev>
References: <594218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594218#issuecomment-7221842242
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594218 --tests`
Commit: [`e808e57a73d2898dedf28095e9d5b50879c84fa3`](https://github.com/NixOS/nixpkgs/commit/e808e57a73d2898dedf28095e9d5b50879c84fa3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e808e57a73d2898dedf28095e9d5b50879c84fa3..pull/594218/head))
Merge: [`0e6220420370c59a44c3853dbac71e68f245ea26`](https://github.com/NixOS/nixpkgs/commit/0e6220420370c59a44c3853dbac71e68f245ea26)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46022119937/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7rsafcmq7fz2y4ic4rp6admph6wgwnw7-rad-key-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/m2s9zbd7xq9ffm85yixd1zp5sywz99gr-rad-key-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/1pr9qi3adcvlwkcjklswmypj0rdqk0b0-rad-key-0.3.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- rad-key

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- rad-key
