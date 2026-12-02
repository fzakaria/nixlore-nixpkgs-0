From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aerc: 0.22.0 -> 0.22.1
Date: Wed, 02 Dec 2026 08:47:34 +0000
Message-ID: <596477.c7339933090@nixpkgs.nixlore.dev>
In-Reply-To: <596477@nixpkgs.nixlore.dev>
References: <596477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596477#issuecomment-7339933090
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`8acb5d7`](https://github.com/Defelo/nixpkgs-review-gha/commit/8acb5d7333171c56870e27ef5bbd1323c5b8b396))

Command: `nixpkgs-review pr 596477 --tests`
Commit: [`a40d025ea07406625ffd4fb789d3184ca84b1584`](https://github.com/NixOS/nixpkgs/commit/a40d025ea07406625ffd4fb789d3184ca84b1584) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a40d025ea07406625ffd4fb789d3184ca84b1584..pull/596477/head))
Merge: [`d4d7aecc4236b368b1e7da8c5131b1533e60cd53`](https://github.com/NixOS/nixpkgs/commit/d4d7aecc4236b368b1e7da8c5131b1533e60cd53)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/46842943588/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/4aza5kms93pgbzw2zx54jj1v8jsdl2r1-aerc-0.22.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/riqivj6pmsjqxfhn4mgbfm419iir0zga-aerc-0.22.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/ipb2bl6cimqhm6qsmr4n19qcslk5gjiz-aerc-0.22.1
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
