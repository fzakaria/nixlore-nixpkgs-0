From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] radicle-desktop: 0.16.0 -> 0.17.0
Date: Fri, 09 Oct 2026 16:07:50 +0000
Message-ID: <572146.c6084631288@nixpkgs.nixlore.dev>
In-Reply-To: <572146@nixpkgs.nixlore.dev>
References: <572146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572146#issuecomment-6084631288
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`626c294`](https://github.com/Defelo/nixpkgs-review-gha/commit/626c294a26ccaad6071c73676c70e80fd2ce1435))

Command: `nixpkgs-review pr 572146 --tests`
Commit: [`2f3ea5c7be2054b41016a9a78a2ae99c62d506a2`](https://github.com/NixOS/nixpkgs/commit/2f3ea5c7be2054b41016a9a78a2ae99c62d506a2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2f3ea5c7be2054b41016a9a78a2ae99c62d506a2..pull/572146/head))
Merge: [`c7db0266cf38178cc294b13ca5d0f86ea79ccb36`](https://github.com/NixOS/nixpkgs/commit/c7db0266cf38178cc294b13ca5d0f86ea79ccb36)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/37946090126/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/iwmpjq068ywpzijc16n0jmjlza4c67ki-radicle-desktop-0.17.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rs29lcc4wahrpvk1kdi00lnpl712lylc-radicle-desktop-0.17.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/civpjbznfywkgnd40100gvpv3vhyvkl0-radicle-desktop-0.17.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-desktop

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-desktop
