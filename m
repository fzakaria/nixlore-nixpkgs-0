From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.termgraph: 0.7.6 -> 0.8.1
Date: Fri, 30 Oct 2026 07:52:51 +0000
Message-ID: <579920.c6517733176@nixpkgs.nixlore.dev>
In-Reply-To: <579920@nixpkgs.nixlore.dev>
References: <579920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579920#issuecomment-6517733176
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579920`
Commit: [`5faa4d835ac7d522e0bf151ca603221ee862f768`](https://github.com/NixOS/nixpkgs/commit/5faa4d835ac7d522e0bf151ca603221ee862f768) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5faa4d835ac7d522e0bf151ca603221ee862f768..pull/579920/head))
Merge: [`8af869a02299d63a98fb3c770cff49ec6ab79aa2`](https://github.com/NixOS/nixpkgs/commit/8af869a02299d63a98fb3c770cff49ec6ab79aa2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41021609933/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ydsx00vyd585zn404hk96dqmxgkfxgs8-python3.14-termgraph-0.8.0-dist \
  /nix/store/fl1hrqysbkdmwnhkdxdy5lh8abdgfmhx-python3.13-termgraph-0.8.0 \
  /nix/store/32y4nc9sqkhi3lj63w6scxhkr3jfd5sp-python3.13-termgraph-0.8.0-dist \
  /nix/store/br60nvh3slfgw7w03qk3kqb2d6amaah7-python3.14-termgraph-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hwbf8rzydfmzh2svbhzgwgg532n6bk9h-python3.13-termgraph-0.8.0 \
  /nix/store/qjxsdsq5z07n4j4ff8bdk4iq0smv76qi-python3.14-termgraph-0.8.0 \
  /nix/store/40h4pxifzrk6468035gh7kws4znr77qx-python3.13-termgraph-0.8.0-dist \
  /nix/store/smvxlgxkqk255979iwjr67wydhj21xm6-python3.14-termgraph-0.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.termgraph
- python314Packages.termgraph

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.termgraph
- python314Packages.termgraph
