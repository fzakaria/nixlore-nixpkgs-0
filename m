From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuckya: 0-unstable-2026-09-25 -> 0-unstable-2026-10-10
Date: Mon, 19 Oct 2026 23:52:10 +0000
Message-ID: <576163.c6279929195@nixpkgs.nixlore.dev>
In-Reply-To: <576163@nixpkgs.nixlore.dev>
References: <576163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576163#issuecomment-6279929195
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6322252`](https://github.com/Defelo/nixpkgs-review-gha/commit/6322252741cf0fdf329f5aba959f38a402101a4c))

Command: `nixpkgs-review pr 576163 --tests`
Commit: [`434bdd2e88c6b56969575c48b12c6d30546f678c`](https://github.com/NixOS/nixpkgs/commit/434bdd2e88c6b56969575c48b12c6d30546f678c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/434bdd2e88c6b56969575c48b12c6d30546f678c..pull/576163/head))
Merge: [`6221046267d207522afe33743bff33687eca41f9`](https://github.com/NixOS/nixpkgs/commit/6221046267d207522afe33743bff33687eca41f9)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/39343083949/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ajphyg1z1bvr6b198xb9akw50a34ac03-chuckya-0-unstable-2026-10-10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/0g71fqdzgsgxlfyid5qfnqw8xxqy0rri-chuckya-0-unstable-2026-10-10
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- chuckya

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- chuckya

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
