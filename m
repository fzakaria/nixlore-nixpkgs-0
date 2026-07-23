From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: modernize slightly
Date: Thu, 23 Jul 2026 17:40:28 +0000
Message-ID: <544733.c5061515608@nixpkgs.nixlore.dev>
In-Reply-To: <544733@nixpkgs.nixlore.dev>
References: <544733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544733#issuecomment-5061515608
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 544733`
Commit: [`2714169300222c59961856ab8e734f3bbc19b716`](https://github.com/NixOS/nixpkgs/commit/2714169300222c59961856ab8e734f3bbc19b716) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2714169300222c59961856ab8e734f3bbc19b716..pull/544733/head))
Merge: [`e74fbfee40f2c503e6ab1092c0e87d3fc0e97252`](https://github.com/NixOS/nixpkgs/commit/e74fbfee40f2c503e6ab1092c0e87d3fc0e97252)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/30029943474/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jxvcvlvwsqv075l0vq09szas4g0is8q0-crate2nix-0.15.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/12kynx02w3v5khs4750zyxbys24ahc0h-crate2nix-0.15.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/c705fl9mqap8dmyw8nyrmpy7xzr2f4kz-crate2nix-0.15.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- crate2nix

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- crate2nix

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- crate2nix
