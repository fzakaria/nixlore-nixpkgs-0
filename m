From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flytectl: modernize, bump, adopt
Date: Tue, 14 Jul 2026 07:05:09 +0000
Message-ID: <541717.c4966300901@nixpkgs.nixlore.dev>
In-Reply-To: <541717@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717#issuecomment-4966300901
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 541717`
Commit: [`7d35a4e241fd5c317aed28bec473f9fa53f96b7c`](https://github.com/NixOS/nixpkgs/commit/7d35a4e241fd5c317aed28bec473f9fa53f96b7c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d35a4e241fd5c317aed28bec473f9fa53f96b7c..pull/541717/head))
Merge: [`1560fac63778c0de12a1051c4c333c10edccc6cd`](https://github.com/NixOS/nixpkgs/commit/1560fac63778c0de12a1051c4c333c10edccc6cd)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/29312984583/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/m5qgl4593v9mvr20pgdqdn3wvs13z6vf-flytectl-1.16.8
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/45f1ky48jr10v8zpm9avkpags21j5ah4-flytectl-1.16.8
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4v6rkn37a069lgwpwx74qg7a86ksp1mx-flytectl-1.16.8
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flytectl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flytectl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- flytectl
