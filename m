From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.11.0 -> 0.12.0
Date: Wed, 02 Dec 2026 09:16:41 +0000
Message-ID: <596366.c7340643535@nixpkgs.nixlore.dev>
In-Reply-To: <596366@nixpkgs.nixlore.dev>
References: <596366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596366#issuecomment-7340643535
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`6c44435`](https://github.com/Defelo/nixpkgs-review-gha/commit/6c44435108bc2248e80d85effc2071e00292c861))

Command: `nixpkgs-review pr 596366`
Commit: [`91f7f80e09a1a1e8d66e4d3ced9630637b9bf58b`](https://github.com/NixOS/nixpkgs/commit/91f7f80e09a1a1e8d66e4d3ced9630637b9bf58b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91f7f80e09a1a1e8d66e4d3ced9630637b9bf58b..pull/596366/head))
Merge: [`7132b4b30c7680f13f598015df9316ecd5737137`](https://github.com/NixOS/nixpkgs/commit/7132b4b30c7680f13f598015df9316ecd5737137)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46842216653/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q3dv94zg97iz1h03aa4x32041mwwnpm5-treemd-0.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h9gk91xjy3b74dps10p7315vgc0g04cm-treemd-0.12.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5l0r4yjllgys79y94bghl0gxa9vhi17k-treemd-0.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
