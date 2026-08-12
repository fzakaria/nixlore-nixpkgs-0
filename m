From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sfml_2: remove darwin from badPlatforms, csfml_2: add darwin platform
Date: Wed, 12 Aug 2026 18:30:14 +0000
Message-ID: <550322.c5271068018@nixpkgs.nixlore.dev>
In-Reply-To: <550322@nixpkgs.nixlore.dev>
References: <550322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550322#issuecomment-5271068018
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 550322`
Commit: [`3740bbf54349e82c11185b9c03c54851ce5f7765`](https://github.com/NixOS/nixpkgs/commit/3740bbf54349e82c11185b9c03c54851ce5f7765) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3740bbf54349e82c11185b9c03c54851ce5f7765..pull/550322/head))
Merge: [`31b04ed3efdf87817f2271d2a5a2af7f9c812943`](https://github.com/NixOS/nixpkgs/commit/31b04ed3efdf87817f2271d2a5a2af7f9c812943)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/31627153063/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/x9fm04jy72i055yiyxbd1d84lan3i2gn-csfml-2.6.1 \
  /nix/store/y6w07b1xf6zqrfflchg4z96n2a5n053y-cutecapture-1.4.0 \
  /nix/store/d78sz43x7nac1bqqkdq2kaiv0i9l5mpg-attract-mode-2.7.0-unstable-2024-08-02 \
  /nix/store/r41wkcl8kcjicqydcfrl0j2qny9xr1hv-python3.14-nocturne-0-unstable-2024-06-19 \
  /nix/store/1sbv5573k1155whkfn3zfrbl8qzx86k7-sfml-2.6.2 \
  /nix/store/lwlaygcrjm8hpfjzayycasdn67ahvhwp-antsimulator-3.1 \
  /nix/store/4a6pgslhbdxkl6ppkbn5s7cb07s3vn0s-python3.13-nocturne-0-unstable-2024-06-19 \
  /nix/store/745cb8wgjnj9vqzhxc31x3vyabad0jqp-python3.14-nocturne-0-unstable-2024-06-19-dist \
  /nix/store/c6qj7fh1yjb0sv3axlabwcrvlnr6a9iw-python3.13-nocturne-0-unstable-2024-06-19-dist
```
---
### `aarch64-darwin` (sandbox = relaxed)
:fast_forward: 1 package marked as broken and skipped:

- tests.config-nix-unit
:white_check_mark: 7 packages built:

- antsimulator
- attract-mode
- csfml_2
- cutecapture
- python313Packages.nocturne
- python314Packages.nocturne
- sfml_2
