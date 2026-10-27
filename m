From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs: enable structuredAttrs
Date: Tue, 27 Oct 2026 00:59:08 +0000
Message-ID: <579466.c6431057260@nixpkgs.nixlore.dev>
In-Reply-To: <579466@nixpkgs.nixlore.dev>
References: <579466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579466#issuecomment-6431057260
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579466`
Commit: [`c40a9deb3ce73eea3affceda47db1f22911a2ac2`](https://github.com/NixOS/nixpkgs/commit/c40a9deb3ce73eea3affceda47db1f22911a2ac2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c40a9deb3ce73eea3affceda47db1f22911a2ac2..pull/579466/head))
Merge: [`141e0e21d76e4589c101214c2bf8ea7b57128b19`](https://github.com/NixOS/nixpkgs/commit/141e0e21d76e4589c101214c2bf8ea7b57128b19)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/40429432687/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/vpcxd1skib3385xs84xn2787xmdn3bys-git-pkgs-0.21.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/1s33bqv1j6ajk7ch9933ga0hnmqjp8f1-git-pkgs-0.21.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/8k0z8vvln6ig256ipmy4lfh1nk9acqlp-git-pkgs-0.21.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- git-pkgs

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- git-pkgs

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- git-pkgs
