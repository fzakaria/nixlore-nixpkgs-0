From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] rad-key: 0.2.2 -> 0.3.0
Date: Fri, 27 Nov 2026 16:57:29 +0000
Message-ID: <594259.c7223863789@nixpkgs.nixlore.dev>
In-Reply-To: <594259@nixpkgs.nixlore.dev>
References: <594259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594259#issuecomment-7223863789
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 594259 --tests`
Commit: [`dfb63ff7cabdbd13512b95a228a11ef1c832359b`](https://github.com/NixOS/nixpkgs/commit/dfb63ff7cabdbd13512b95a228a11ef1c832359b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfb63ff7cabdbd13512b95a228a11ef1c832359b..pull/594259/head))
Merge: [`ecfb0e8ebd16b1a44a4bd138a56d9cda97a92bbe`](https://github.com/NixOS/nixpkgs/commit/ecfb0e8ebd16b1a44a4bd138a56d9cda97a92bbe)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46037030259/attempts/1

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
