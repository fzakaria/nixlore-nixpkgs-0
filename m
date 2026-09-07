From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ketesa: 1.4.0 -> 1.5.0
Date: Mon, 07 Sep 2026 16:34:33 +0000
Message-ID: <560939.c5573477219@nixpkgs.nixlore.dev>
In-Reply-To: <560939@nixpkgs.nixlore.dev>
References: <560939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560939#issuecomment-5573477219
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`1acf00f`](https://github.com/Defelo/nixpkgs-review-gha/commit/1acf00fad45157765695c7fbdeb5f7151ae42b92))

Command: `nixpkgs-review pr 560939`
Commit: [`9fa3885a78983acf67656c081fc0186bc0702777`](https://github.com/NixOS/nixpkgs/commit/9fa3885a78983acf67656c081fc0186bc0702777) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fa3885a78983acf67656c081fc0186bc0702777..pull/560939/head))
Merge: [`757d0c7d1ad984b8e63bf9445179aa1e3946a0a2`](https://github.com/NixOS/nixpkgs/commit/757d0c7d1ad984b8e63bf9445179aa1e3946a0a2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/34143323766/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/39w4k3810zgp9yfysyrw8y9yjqw6a8ap-ketesa-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y8s9jpvnm02micw4897w3q6ak7p5arxv-ketesa-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/q40amhrcjf2dsmflj1a3jn4698x93afl-ketesa-1.5.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ketesa

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- ketesa
