From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-anthropic: 1.2.0 -> 1.3.0
Date: Sun, 04 Jan 2026 17:29:26 +0000
Message-ID: <475494.c3708273101@nixpkgs.nixlore.dev>
In-Reply-To: <475494@nixpkgs.nixlore.dev>
References: <475494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475494#issuecomment-3708273101
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475494`
Commit: [`2d1e187b9fcccba51315922af7b1f50a063005a3`](https://github.com/NixOS/nixpkgs/commit/2d1e187b9fcccba51315922af7b1f50a063005a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d1e187b9fcccba51315922af7b1f50a063005a3..pull/475494/head))
Merge: [`d3ea5c2dda53209bd0775bb3fffaa516409630d1`](https://github.com/NixOS/nixpkgs/commit/d3ea5c2dda53209bd0775bb3fffaa516409630d1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696185890

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475494-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/kmfj8nam36cwl2kkk7s9scspxw00pwja-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/qw4sh1474znf8jfamnakm2njfn0zg27c-python3.13-langchain-anthropic-1.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-475494-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j7vi3pj92gvpv8y3is0fdqwbydfcqdpw-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/1lg6i0gv07wxajpk9wfpdbzagi870c13-python3.13-langchain-anthropic-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-475494-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/18ifggmmdgismfhkv8isxm7av4jmwmfw-python3.13-langchain-anthropic-1.3.0 \
  /nix/store/qrlbir7w724wdkmwky9nfpmv180fn36x-python3.13-langchain-anthropic-1.3.0-dist \
  /nix/store/xa5lhlpsdamlx0bvz9152m0i5bzg8h2h-python3.14-langchain-anthropic-1.3.0 \
  /nix/store/hp5ri8a1mpky3329kgcwjdj39pzlqyla-python3.14-langchain-anthropic-1.3.0-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist

  :white_check_mark: 2 packages built:

- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist

  :white_check_mark: 2 packages built:

- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python313Packages.langchain-anthropic
- python313Packages.langchain-anthropic.dist
- python314Packages.langchain-anthropic
- python314Packages.langchain-anthropic.dist
