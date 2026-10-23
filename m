From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.troi: 2026.07.31.0 -> 2026.09.01.0
Date: Fri, 23 Oct 2026 01:06:13 +0000
Message-ID: <561367.c6354899052@nixpkgs.nixlore.dev>
In-Reply-To: <561367@nixpkgs.nixlore.dev>
References: <561367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561367#issuecomment-6354899052
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561367`
Commit: [`56fca05452a3076671e80bd5841a29c86c55d45d`](https://github.com/NixOS/nixpkgs/commit/56fca05452a3076671e80bd5841a29c86c55d45d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/56fca05452a3076671e80bd5841a29c86c55d45d..pull/561367/head))
Merge: [`36ab27bfea2a3099b1d9c0a6e3b11353e741f61d`](https://github.com/NixOS/nixpkgs/commit/36ab27bfea2a3099b1d9c0a6e3b11353e741f61d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39874117915/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d6bq85bc06gwk5avs5vzs8lqjr0v7b8n-python3.13-troi-2026.09.01.0-dist \
  /nix/store/n5npzrvbd6n3pjh9q773y5yq5cgg36fy-python3.13-troi-2026.09.01.0 \
  /nix/store/b1sydjy7cfzsrbgp23crxbivcq2998cz-python3.14-troi-2026.09.01.0 \
  /nix/store/c5m7z887fvhgyasinn7yf8zkmgc3kck2-python3.14-troi-2026.09.01.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cp149v426wa1gqzssy208sdjwkp02jsp-python3.13-troi-2026.09.01.0 \
  /nix/store/fvnii3m9v06qmqiv8s9cll9ixdpj7ya7-python3.14-troi-2026.09.01.0-dist \
  /nix/store/k0jrrd1a0ik4wvpqcgghhxniy9cy7knv-python3.13-troi-2026.09.01.0-dist \
  /nix/store/lpllfyvhs54idw7g1r17yfw00np4asr1-python3.14-troi-2026.09.01.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51snsagmmrc0y7rxfmhh10yphwfihcp8-python3.13-troi-2026.09.01.0 \
  /nix/store/sgj7k48m94h70hmimqvcalw7w2h73jkq-python3.14-troi-2026.09.01.0-dist \
  /nix/store/srp5fxr5f2h52nw7jb312gvgwv0b8mxf-python3.13-troi-2026.09.01.0-dist \
  /nix/store/gaxnfmrd2r83ylfig3z3zhx9c5hjm68w-python3.14-troi-2026.09.01.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.troi
- python313Packages.troi

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.troi
- python313Packages.troi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.troi
- python314Packages.troi
