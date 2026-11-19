From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asmjit: 0-unstable-2026-03-26 -> 0-unstable-2026-11-04
Date: Thu, 19 Nov 2026 02:20:21 +0000
Message-ID: <589410.c6997694759@nixpkgs.nixlore.dev>
In-Reply-To: <589410@nixpkgs.nixlore.dev>
References: <589410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589410#issuecomment-6997694759
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589410`
Commit: [`238e25ed768be16a1c58b4d81603c9ec40554723`](https://github.com/NixOS/nixpkgs/commit/238e25ed768be16a1c58b4d81603c9ec40554723) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/238e25ed768be16a1c58b4d81603c9ec40554723..pull/589410/head))
Merge: [`f2e105927acc218566cd123a16756db91d762447`](https://github.com/NixOS/nixpkgs/commit/f2e105927acc218566cd123a16756db91d762447)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44417342167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cyr00g5x6b5a9dv90nz5awqrd96qqfwl-asmjit-0-unstable-2026-11-04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dzk8bs0d37s4mvs56b86f4nf1mqi9mr1-asmjit-0-unstable-2026-11-04
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qcxvrbnbz64ahjkskpg2bdjb3vp7hdp8-asmjit-0-unstable-2026-11-04
```
---
### `x86_64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- docling
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-parse
- python313Packages.docling
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python313Packages.docling-serve
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.docling-jobkit
- python314Packages.docling
- qmapshack
- python314Packages.llama-index-readers-docling

  :white_check_mark: 1 package built:

- asmjit

---
### `aarch64-linux`

  :x: 19 packages failed to build:

- blend2d
- pdf4qt
- docling
- docling-serve
- python313Packages.docling
- python313Packages.docling-parse
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python314Packages.docling
- python313Packages.docling-serve
- python314Packages.docling-jobkit
- python314Packages.docling-parse
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.docling-mcp
- python314Packages.llama-index-readers-docling
- qmapshack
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
