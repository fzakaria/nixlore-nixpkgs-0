From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitsnip: 0.1.1 -> 0.2.1
Date: Sun, 08 Nov 2026 00:06:46 +0000
Message-ID: <584708.c6714832173@nixpkgs.nixlore.dev>
In-Reply-To: <584708@nixpkgs.nixlore.dev>
References: <584708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584708#issuecomment-6714832173
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 584708`
Commit: [`01a53f5be172d50a6465e9aa1b269019731827b2`](https://github.com/NixOS/nixpkgs/commit/01a53f5be172d50a6465e9aa1b269019731827b2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/01a53f5be172d50a6465e9aa1b269019731827b2..pull/584708/head))
Merge: [`51c42a7cc0408d147354a6cdd51d3aa0673a9948`](https://github.com/NixOS/nixpkgs/commit/51c42a7cc0408d147354a6cdd51d3aa0673a9948)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42427700261/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1jv5k2kfcs75wv6apqfn1y4ndsg6wn49-gitsnip-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/acryr4f92ly608csm7dvfnv48z33wmkn-gitsnip-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7rxdvxjmahzz75l8ln1g7p7q83giks1m-gitsnip-0.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gitsnip

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gitsnip

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gitsnip
