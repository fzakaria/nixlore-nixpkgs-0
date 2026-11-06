From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: 0-unstable-2026-03-26 -> 0-unstable-2026-11-04
Date: Fri, 06 Nov 2026 03:53:17 +0000
Message-ID: <583545.c6676409571@nixpkgs.nixlore.dev>
In-Reply-To: <583545@nixpkgs.nixlore.dev>
References: <583545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583545#issuecomment-6676409571
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583545`
Commit: [`dcf48544eb401597736a06d97dfe39683f859563`](https://github.com/NixOS/nixpkgs/commit/dcf48544eb401597736a06d97dfe39683f859563) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dcf48544eb401597736a06d97dfe39683f859563..pull/583545/head))
Merge: [`00d8613318b7a60a2e72efe58969242f1bd61ce2`](https://github.com/NixOS/nixpkgs/commit/00d8613318b7a60a2e72efe58969242f1bd61ce2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42146685755/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhbzgc9m04sc973l9mynqhxdlvaax7zr-asmjit-0-unstable-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ir48zdmy1ryvbx6ynyiw2nxvzhqw2iy6-asmjit-0-unstable-2026-11-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ns67vq6738hmysr4xf85g77iqbgjyzpg-asmjit-0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- docling
- docling-serve
- python313Packages.docling
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-serve
- python313Packages.docling-jobkit
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling
- qmapshack
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit

---
### `aarch64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- python313Packages.docling
- docling
- docling-serve
- python313Packages.docling-jobkit
- python313Packages.docling-parse
- python313Packages.docling-serve
- python313Packages.docling-mcp
- python314Packages.docling
- python313Packages.docling-slim
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling-jobkit
- qmapshack
- python314Packages.llama-index-readers-docling
- python313Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit

---
### `aarch64-darwin` (sandbox = true)

  :x: 14 packages failed to build:

- blend2d
- docling
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-slim
- python314Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit
