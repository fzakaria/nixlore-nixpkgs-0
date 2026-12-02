From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.11] aerc: 0.22.0 -> 0.22.1
Date: Wed, 02 Dec 2026 10:42:42 +0000
Message-ID: <596522.c7342869454@nixpkgs.nixlore.dev>
In-Reply-To: <596522@nixpkgs.nixlore.dev>
References: <596522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596522#issuecomment-7342869454
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 596522 --tests`
Commit: [`250902eb48f478afa0609c796d8806892a829705`](https://github.com/NixOS/nixpkgs/commit/250902eb48f478afa0609c796d8806892a829705) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/250902eb48f478afa0609c796d8806892a829705..pull/596522/head))
Merge: [`4b55dedf32dec6c39a8f8c95771416fa88bcfaf2`](https://github.com/NixOS/nixpkgs/commit/4b55dedf32dec6c39a8f8c95771416fa88bcfaf2)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46862543484/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/6drsww8vdyflvkpw2h74zhnpw7jsv5h9-aerc-0.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ijpspgc566vj9gxdxgpz79lp9124j3ig-aerc-0.22.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/b1ihdsl4il2dhn8px5jfi44qjcnd42jy-aerc-0.22.1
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
