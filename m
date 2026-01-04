From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langchain-aws: 1.1.1 -> 1.2.0
Date: Sun, 04 Jan 2026 18:09:37 +0000
Message-ID: <474635.c3708302443@nixpkgs.nixlore.dev>
In-Reply-To: <474635@nixpkgs.nixlore.dev>
References: <474635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474635#issuecomment-3708302443
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 474635`
Commit: [`0fd4a5bb15299d5203e9a42f2ee31b3fd0f707ae`](https://github.com/NixOS/nixpkgs/commit/0fd4a5bb15299d5203e9a42f2ee31b3fd0f707ae) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fd4a5bb15299d5203e9a42f2ee31b3fd0f707ae..pull/474635/head))
Merge: [`037ebb686f0ac2aaca712184977b725a8fdff37e`](https://github.com/NixOS/nixpkgs/commit/037ebb686f0ac2aaca712184977b725a8fdff37e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20696883841

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474635-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/160acb4m57bdrmyc3pxnz32xngzjmnr2-python3.13-langchain-aws-1.2.0 \
  /nix/store/k8fld9j9sag3cshj98bak14z7376wdi4-python3.13-langchain-aws-1.2.0-dist \
  /nix/store/pnicipgbk978h869jxhyrv8ffbm6nji5-python3.14-langchain-aws-1.2.0 \
  /nix/store/6m5s1faiw5c5x3ijj5jkn51xk9fis71f-python3.14-langchain-aws-1.2.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-474635-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5jw18kq4yq6639fzni8gs5hffjy3dlcb-python3.13-langchain-aws-1.2.0 \
  /nix/store/z3cz2f314xq1qq07rz8cv3ij9bdhn1k9-python3.13-langchain-aws-1.2.0-dist \
  /nix/store/0g5wnxczkrihvg5q41gnzv5likyp8g74-python3.14-langchain-aws-1.2.0 \
  /nix/store/4xh0m6z469kfivf7qzy2xzmmmwdihb66-python3.14-langchain-aws-1.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-474635-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xaad8bgsvwfizawqppl94d7hb3ayad7b-python3.13-langchain-aws-1.2.0 \
  /nix/store/p3cn3p0x4rvqdqgvlhlvjyjwcp9243nc-python3.13-langchain-aws-1.2.0-dist \
  /nix/store/xiawj4c9as9rin9sf96rc96b8v1k5k9f-python3.14-langchain-aws-1.2.0 \
  /nix/store/cbka602z61cmva8gx5hh31h8jznj8hgp-python3.14-langchain-aws-1.2.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- python313Packages.langchain-aws
- python313Packages.langchain-aws.dist
- python314Packages.langchain-aws
- python314Packages.langchain-aws.dist
