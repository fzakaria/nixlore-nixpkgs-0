From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neverest: fix build issue with dependency
Date: Sat, 14 Nov 2026 11:04:52 +0000
Message-ID: <588063.c6876333908@nixpkgs.nixlore.dev>
In-Reply-To: <588063@nixpkgs.nixlore.dev>
References: <588063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588063#issuecomment-6876333908
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 588063`
Commit: [`ce91569ff0e9abd4bc1b65f85e74d493d94fb32f`](https://github.com/NixOS/nixpkgs/commit/ce91569ff0e9abd4bc1b65f85e74d493d94fb32f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce91569ff0e9abd4bc1b65f85e74d493d94fb32f..pull/588063/head))
Merge: [`97a24dca27813420326ba929511f82209131808f`](https://github.com/NixOS/nixpkgs/commit/97a24dca27813420326ba929511f82209131808f)

Triggered by @gabyx (647437)
Logs: https://github.com/gabyx/nixpkgs-review-gha/actions/runs/43587854222/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/1ccdajzrcd5d5x3f8v82ds091k3cd1kl-neverest-1.0.0-beta
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gabyx-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gabyx-nixpkgs-review-gha.cachix.org-1:WmO023mKYUX1kbPU+7usdmSQ5T8wGdTePPJHkcmlYws=
  ' \
  /nix/store/iwzf2jyv77b5c67xnafz2nc52ms7jybi-neverest-1.0.0-beta
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- neverest

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- neverest
