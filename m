From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpmgr: 0.17.0 -> 0.18.0
Date: Sun, 26 Apr 2026 20:17:42 +0000
Message-ID: <513336.c4322912211@nixpkgs.nixlore.dev>
In-Reply-To: <513336@nixpkgs.nixlore.dev>
References: <513336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513336#issuecomment-4322912211
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513336`
Commit: [`0bdf29dd36e0f63bbf8a41082a95fc36d84335d4`](https://github.com/NixOS/nixpkgs/commit/0bdf29dd36e0f63bbf8a41082a95fc36d84335d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bdf29dd36e0f63bbf8a41082a95fc36d84335d4..pull/513336/head))
Merge: [`f967263174d1cf4c8c8c87f7b43dbbf319ef1f23`](https://github.com/NixOS/nixpkgs/commit/f967263174d1cf4c8c8c87f7b43dbbf319ef1f23)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965975533

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513336-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rnnmpr1jxxs67yrmmyxjvx5kbd7a685s-smpmgr-0.18.0 \
  /nix/store/pfqfpwcyf1faarzbisgd1rc563l5qi09-smpmgr-0.18.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513336-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7jswa2bmb5bjb8v512mldf05j40nmfaq-smpmgr-0.18.0 \
  /nix/store/8d80y980hhhzy7fr51xc0z1saxd18ab2-smpmgr-0.18.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513336-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/47rgfvp1kzwydah01mvgkqgxy5cbk7np-smpmgr-0.18.0 \
  /nix/store/4rpaw7fahd37v0cllmhq1ys8pylh4m7a-smpmgr-0.18.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513336-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w6995j0wmi8gqvlj5fg6jc4qz05m6gy7-smpmgr-0.18.0 \
  /nix/store/cv7a42pk6d1vyi1fwdqjicaid6h8qxws-smpmgr-0.18.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- smpmgr
- smpmgr.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- smpmgr
- smpmgr.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- smpmgr
- smpmgr.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- smpmgr
- smpmgr.dist
