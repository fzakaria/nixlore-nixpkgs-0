From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] utpm: use libgit2 over vendored version
Date: Wed, 07 Oct 2026 01:22:49 +0000
Message-ID: <571123.c6028845071@nixpkgs.nixlore.dev>
In-Reply-To: <571123@nixpkgs.nixlore.dev>
References: <571123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571123#issuecomment-6028845071
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 571123`
Commit: [`668e4550eeb87de7b57fb89eb6f000ea2ad993df`](https://github.com/NixOS/nixpkgs/commit/668e4550eeb87de7b57fb89eb6f000ea2ad993df) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/668e4550eeb87de7b57fb89eb6f000ea2ad993df..pull/571123/head))
Merge: [`b20270f177124001542312d969fb5b5f66fbd4ad`](https://github.com/NixOS/nixpkgs/commit/b20270f177124001542312d969fb5b5f66fbd4ad)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/37555342860/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9zj6n3mzchd83k68qcn3kmd2mqczpn4v-utpm-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/8m7fpn09n30vqw2nyl9aj8j52c5kbzs3-utpm-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- utpm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- utpm

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- utpm
