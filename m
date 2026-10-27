From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: enable structuredAttrs
Date: Tue, 27 Oct 2026 01:14:18 +0000
Message-ID: <579471.c6431263920@nixpkgs.nixlore.dev>
In-Reply-To: <579471@nixpkgs.nixlore.dev>
References: <579471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579471#issuecomment-6431263920
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 579471`
Commit: [`84f164bfca0bd696abcdfdfe51005469edd3e08e`](https://github.com/NixOS/nixpkgs/commit/84f164bfca0bd696abcdfdfe51005469edd3e08e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84f164bfca0bd696abcdfdfe51005469edd3e08e..pull/579471/head))
Merge: [`8e23623e4885568eb02588e47fa067b59124f033`](https://github.com/NixOS/nixpkgs/commit/8e23623e4885568eb02588e47fa067b59124f033)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/40430229075/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/j6i3p6kkhh0893k3kmxrdr01rcspvk2q-gotosocial-0.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/31y61wa3fplzyswx8nr6c6g3zl32s8kz-gotosocial-0.22.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/yhh1y32s74kwnpgnjich2rm23djy7qg3-gotosocial-0.22.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gotosocial
