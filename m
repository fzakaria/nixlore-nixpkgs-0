From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] google-chrome: 143.0.7499.146 -> 143.0.7499.169
Date: Thu, 18 Dec 2025 22:55:38 +0000
Message-ID: <472204.c3672604809@nixpkgs.nixlore.dev>
In-Reply-To: <472204@nixpkgs.nixlore.dev>
References: <472204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472204#issuecomment-3672604809
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 472204`
Commit: [`d49c8cfe6c2442e040ee6ff261db2cc5fe52550f`](https://github.com/NixOS/nixpkgs/commit/d49c8cfe6c2442e040ee6ff261db2cc5fe52550f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d49c8cfe6c2442e040ee6ff261db2cc5fe52550f..pull/472204/head))
Merge: [`355e993ae374679eee487398c886b0d21a0fa541`](https://github.com/NixOS/nixpkgs/commit/355e993ae374679eee487398c886b0d21a0fa541)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20353728000

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-472204-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jzw36z3gdd44q3j5zrmgdsdc5p0fvxwf-google-chrome-143.0.7499.169 \
  /nix/store/4rxx344hlnf6lyfda128l5zf0c95z8zr-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472204-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mdcb3xxb22iyk9ncazi34cmrjprwwjhx-google-chrome-143.0.7499.170 \
  /nix/store/yzh3n3wb6yzxcq9z84qcg2a8ppda45vn-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-472204-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/17b0vsmn7j95xw28b1jazba5mqwq3pqc-google-chrome-143.0.7499.170 \
  /nix/store/pnkszwkj986rh5dhnawdw8lz734aa05z-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
