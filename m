From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-artifact: 0.19.0 -> 0.20.0
Date: Thu, 24 Sep 2026 16:21:50 +0000
Message-ID: <566558.c5817947055@nixpkgs.nixlore.dev>
In-Reply-To: <566558@nixpkgs.nixlore.dev>
References: <566558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566558#issuecomment-5817947055
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5c597c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/5c597c3fb2ff08c213fcc843bf8f3cc9a0e9b5fc))

Command: `nixpkgs-review pr 566558 --tests`
Commit: [`9bd9815347e3e22685c663e2501e7f0522b7317a`](https://github.com/NixOS/nixpkgs/commit/9bd9815347e3e22685c663e2501e7f0522b7317a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bd9815347e3e22685c663e2501e7f0522b7317a..pull/566558/head))
Merge: [`df563d5e5a6267c0a56fe2d738957c7e7b342094`](https://github.com/NixOS/nixpkgs/commit/df563d5e5a6267c0a56fe2d738957c7e7b342094)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/36024701581/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/59s70fkjnxdfzhbcgsh2z30d4sxkiqbk-radicle-artifact-0.20.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/n3553l63jxzw0sjkls6crybhrx09yv9r-radicle-artifact-0.20.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vmggrjc0p2xka5zwwaabiscc8q5q0sw2-radicle-artifact-0.20.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-artifact

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-artifact
