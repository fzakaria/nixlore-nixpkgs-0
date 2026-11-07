From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] annapurna-sil: 2.100 -> 3.000
Date: Sat, 07 Nov 2026 09:02:15 +0000
Message-ID: <583999.c6704809267@nixpkgs.nixlore.dev>
In-Reply-To: <583999@nixpkgs.nixlore.dev>
References: <583999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583999#issuecomment-6704809267
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 583999`
Commit: [`a1dc6505d4ab936be78a8f8a971dbe4c49f15e9f`](https://github.com/NixOS/nixpkgs/commit/a1dc6505d4ab936be78a8f8a971dbe4c49f15e9f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a1dc6505d4ab936be78a8f8a971dbe4c49f15e9f..pull/583999/head))
Merge: [`bdc6a52c8ce7a728553fad78fe1f9d4e9d01dfc4`](https://github.com/NixOS/nixpkgs/commit/bdc6a52c8ce7a728553fad78fe1f9d4e9d01dfc4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42357406832/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p6nx285y3sfzdaac4jhpprj0qxay38a4-annapurna-sil-3.000
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qvh4a7qw3ssb5d0d3w5lddd5yfjsm1jl-annapurna-sil-3.000
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ll6k6cy7s7a73ji6pz4d3h6i1qghqbf5-annapurna-sil-3.000
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- annapurna-sil

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- annapurna-sil

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- annapurna-sil
