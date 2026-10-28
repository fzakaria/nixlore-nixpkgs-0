From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openshell: 0.0.116 -> 0.1.7
Date: Wed, 28 Oct 2026 20:27:28 +0000
Message-ID: <569334.c6479914744@nixpkgs.nixlore.dev>
In-Reply-To: <569334@nixpkgs.nixlore.dev>
References: <569334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569334#issuecomment-6479914744
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bfa707b`](https://github.com/Defelo/nixpkgs-review-gha/commit/bfa707b6886559a5de1a37f382be1963e1d22ad8))

Command: `nixpkgs-review pr 569334`
Commit: [`14b68cd1a07e975a741cba4c8549ee377ba86dff`](https://github.com/NixOS/nixpkgs/commit/14b68cd1a07e975a741cba4c8549ee377ba86dff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/14b68cd1a07e975a741cba4c8549ee377ba86dff..pull/569334/head))
Merge: [`9fdcc467e3343de494e6cde0110750307da21f5a`](https://github.com/NixOS/nixpkgs/commit/9fdcc467e3343de494e6cde0110750307da21f5a)

Logs: https://github.com/bachp/nixpkgs-review-gha/actions/runs/40754542649/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://bachp-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    bachp-nixpkgs-review-gha.cachix.org-1:CI/v+Fc0RnhFck42q60eNjzTJ2fp6HglnI75SuE4PeY=
  ' \
  /nix/store/75fkisx853zhbr8vyl47r3d7fxq8daqx-openshell-0.1.6
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- openshell

---
### `aarch64-linux`

  :x: 1 package failed to build:

- openshell

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- openshell
