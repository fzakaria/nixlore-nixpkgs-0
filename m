From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitti3: standardize version number, set updateScript
Date: Sat, 15 Nov 2025 19:15:48 +0000
Message-ID: <444822.c3536795511@nixpkgs.nixlore.dev>
In-Reply-To: <444822@nixpkgs.nixlore.dev>
References: <444822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444822#issuecomment-3536795511
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444822`
Commit: [`4d4cbcc328fbfbe0dee062283311dfcbe5fb60a8`](https://github.com/NixOS/nixpkgs/commit/4d4cbcc328fbfbe0dee062283311dfcbe5fb60a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4d4cbcc328fbfbe0dee062283311dfcbe5fb60a8..pull/444822/head))
Merge: [`609ddcc68563b59a6d56a2e8fb429230e74a762f`](https://github.com/NixOS/nixpkgs/commit/609ddcc68563b59a6d56a2e8fb429230e74a762f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19394290874

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444822-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y83w50nppfrj3w55vh39gxigg6p95ks5-kitti3-0.5.1-unstable-2021-09-10 \
  /nix/store/7r5y9ha6pljw88wl111mkm2s20bdl498-kitti3-0.5.1-unstable-2021-09-10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444822-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fm82blmkcv135k4v8k0zybr6rhq299qi-kitti3-0.5.1-unstable-2021-09-10 \
  /nix/store/cs47br908rxyg3a61q19gbakc4j65hll-kitti3-0.5.1-unstable-2021-09-10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- kitti3
- kitti3.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- kitti3
- kitti3.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
