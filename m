From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] depot-cli: init at 2.101.73
Date: Wed, 09 Sep 2026 17:24:36 +0000
Message-ID: <541710.c5605979967@nixpkgs.nixlore.dev>
In-Reply-To: <541710@nixpkgs.nixlore.dev>
References: <541710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541710#issuecomment-5605979967
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 541710`
Commit: [`19fd1ec1389f2fc52558ad349f9aa5217685714d`](https://github.com/NixOS/nixpkgs/commit/19fd1ec1389f2fc52558ad349f9aa5217685714d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19fd1ec1389f2fc52558ad349f9aa5217685714d..pull/541710/head))
Merge: [`1af627363d6e481f3f090aad6ad7a6d2da570caa`](https://github.com/NixOS/nixpkgs/commit/1af627363d6e481f3f090aad6ad7a6d2da570caa)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/34381865063/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9k7swxprka9y32rvkcpbmz1phhsdm0mz-depot-cli-2.101.73
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/4yrchxy0vhhhyr4b7rndqmbr3wmr3g1f-depot-cli-2.101.73
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- depot-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- depot-cli

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- depot-cli
