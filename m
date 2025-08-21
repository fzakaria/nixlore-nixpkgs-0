From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mhabit: init at 1.21.0+118
Date: Thu, 21 Aug 2025 20:19:44 +0000
Message-ID: <426803.c3211961655@nixpkgs.nixlore.dev>
In-Reply-To: <426803@nixpkgs.nixlore.dev>
References: <426803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426803#issuecomment-3211961655
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426803`
Commit: [`af0a250e2fc66e818995aed80129a4cb37f68033`](https://github.com/NixOS/nixpkgs/commit/af0a250e2fc66e818995aed80129a4cb37f68033) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af0a250e2fc66e818995aed80129a4cb37f68033..pull/426803/head))
Merge: [`6fb14b56c47e90f2bed54a0553af2bbb56cff482`](https://github.com/NixOS/nixpkgs/commit/6fb14b56c47e90f2bed54a0553af2bbb56cff482)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17137754548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426803-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mc6h49smwyi6zbqyqaql4sv3kkai1frm-mhabit-1.17.2+95 \
  /nix/store/xmvxjcaw1jixrw8a1p7hcqa1mmjqmv22-mhabit-1.17.2+95-debug \
  /nix/store/6jgawdd5k3a0fxk6jczm5mqmv5mc6ny7-mhabit-1.17.2+95-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-426803-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfhrh33qynl37z21jk66ncvgzn39pvp9-mhabit-1.17.2+95 \
  /nix/store/zq8kjk99gnxlrkm4ccfg3m0fj86dhrxi-mhabit-1.17.2+95-debug \
  /nix/store/c41il5l1g0g3rwsincsqji12l9qa2c3z-mhabit-1.17.2+95-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- mhabit
- mhabit.debug
- mhabit.pubcache

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- mhabit
- mhabit.debug
- mhabit.pubcache
