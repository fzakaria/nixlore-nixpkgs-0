From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] code-cursor: add mime registration
Date: Sat, 18 Apr 2026 17:51:52 +0000
Message-ID: <507402.c4274256064@nixpkgs.nixlore.dev>
In-Reply-To: <507402@nixpkgs.nixlore.dev>
References: <507402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507402#issuecomment-4274256064
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 507402`
Commit: [`83f6805a7c4e86a051dcb163858f16f56571d9f2`](https://github.com/NixOS/nixpkgs/commit/83f6805a7c4e86a051dcb163858f16f56571d9f2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f6805a7c4e86a051dcb163858f16f56571d9f2..pull/507402/head))
Merge: [`7c90a202762630461192f772830ca23afb2df0b9`](https://github.com/NixOS/nixpkgs/commit/7c90a202762630461192f772830ca23afb2df0b9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24610300802

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507402-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v8n925sgy1kmymca9487rbk8q1jr3las-cursor-3.1.15 \
  /nix/store/gffcgf1gbj537z4vkin5i52xgk1713z7-cursor-3.1.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-507402-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wjlj9x5kfxsri1sqs2lgdkn51nv7mjka-cursor-3.1.15 \
  /nix/store/9h1zsx0ymwqmxrs1d2y7baaj7yhpzwxz-cursor-3.1.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507402-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/h7g3pc5kf7h53lsaah11vmk7f99sl6gy-cursor-3.1.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-507402-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/frnryy2ka1mj90jyrfm432k8bclhk9k1-cursor-3.1.15
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- code-cursor
- code-cursor-fhs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- code-cursor

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- code-cursor
