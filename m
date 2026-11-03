From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: enable structuredAttrs
Date: Tue, 03 Nov 2026 23:58:44 +0000
Message-ID: <582892.c6618612529@nixpkgs.nixlore.dev>
In-Reply-To: <582892@nixpkgs.nixlore.dev>
References: <582892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582892#issuecomment-6618612529
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`7077c3b`](https://github.com/Defelo/nixpkgs-review-gha/commit/7077c3b3dc3de9bf8567ba65f2984be538049417))

Command: `nixpkgs-review pr 582892 --tests`
Commit: [`04e5485604e7619bf89109e36558abea72961063`](https://github.com/NixOS/nixpkgs/commit/04e5485604e7619bf89109e36558abea72961063) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04e5485604e7619bf89109e36558abea72961063..pull/582892/head))
Merge: [`8b24b300b44693bc945c142b7a7e7926ed8253a9`](https://github.com/NixOS/nixpkgs/commit/8b24b300b44693bc945c142b7a7e7926ed8253a9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/41742478170/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/9psl70lghidrmkvxyfm4cl61lmxa7scq-aerc-0.22.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zgqnyln76bvylc40x1lcsyxqkbnfq9s4-aerc-0.22.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/hpr92y80m0fpissw6hm36lfrh3r3fd7y-aerc-0.22.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- aerc

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- aerc
