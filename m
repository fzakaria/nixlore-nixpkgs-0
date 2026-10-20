From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alpaca: fix build with structuredAttrs
Date: Tue, 20 Oct 2026 21:02:49 +0000
Message-ID: <576500.c6301421576@nixpkgs.nixlore.dev>
In-Reply-To: <576500@nixpkgs.nixlore.dev>
References: <576500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576500#issuecomment-6301421576
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 576500 -c commit`
Commit: [`c819238c3b7754b2c2a5b4f714ccba9c613324cb`](https://github.com/NixOS/nixpkgs/commit/c819238c3b7754b2c2a5b4f714ccba9c613324cb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c819238c3b7754b2c2a5b4f714ccba9c613324cb..pull/576500/head))
Merge: [`dd0bacf96798b7e7416159387f533fd095b543c4`](https://github.com/NixOS/nixpkgs/commit/dd0bacf96798b7e7416159387f533fd095b543c4)

Triggered by @rntpts (325411005)
Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/39486265690/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/f31cqxg3gnrh0cd1v96qxa2k8zg6zp40-alpaca-9.2.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/g5qblhshlbkwibn04mlyc5sb16g9y0hb-alpaca-9.2.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- alpaca

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- alpaca
