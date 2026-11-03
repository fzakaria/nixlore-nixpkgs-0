From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anko: fix reproducibility, enable structuredAttrs
Date: Tue, 03 Nov 2026 23:33:45 +0000
Message-ID: <582289.c6618219713@nixpkgs.nixlore.dev>
In-Reply-To: <582289@nixpkgs.nixlore.dev>
References: <582289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582289#issuecomment-6618219713
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 582289`
Commit: [`b706fc914363e51eb48672ca893f23dbb0092b32`](https://github.com/NixOS/nixpkgs/commit/b706fc914363e51eb48672ca893f23dbb0092b32) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b706fc914363e51eb48672ca893f23dbb0092b32..pull/582289/head))
Merge: [`fb6f683f1ddbe64271a6f326eda7c38100d6c61e`](https://github.com/NixOS/nixpkgs/commit/fb6f683f1ddbe64271a6f326eda7c38100d6c61e)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/41482649904/attempts/4

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/36di8rz6i7j2a6hh0h06wb67ydnav0y4-anko-0.1.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/lj9pp8hwk1qcwjwgm1i5qkaib2dx3b46-anko-0.1.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/a5333m7i01b6jr0fhycp4r8japa0bfa4-anko-0.1.9
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anko

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anko

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- anko
