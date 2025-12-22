From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.52.4 -> 0.53.1
Date: Mon, 22 Dec 2025 12:10:04 +0000
Message-ID: <473263.c3681820365@nixpkgs.nixlore.dev>
In-Reply-To: <473263@nixpkgs.nixlore.dev>
References: <473263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473263#issuecomment-3681820365
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473263`
Commit: [`f5735569acceadc18072f76d9b55abf39d0f7d46`](https://github.com/NixOS/nixpkgs/commit/f5735569acceadc18072f76d9b55abf39d0f7d46) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f5735569acceadc18072f76d9b55abf39d0f7d46..pull/473263/head))
Merge: [`0bf67cf1cad1bd1de5284b29784d371d28dc3617`](https://github.com/NixOS/nixpkgs/commit/0bf67cf1cad1bd1de5284b29784d371d28dc3617)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/20431237548

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473263-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/zv4vb6xxg0in7x8app3lddsidbgr11yl-anytype-heart-0.44.0-nightly.20251218.1 \
  /nix/store/rvsd86gf5d7s1smkcwzc0p6q1hqg9vv1-anytype-0.53.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473263-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7ha6h3gqjphl07yi6airnqvq9w2l3pfn-anytype-0.53.0 \
  /nix/store/f0p2cjd7nxnzy182s0qp0rgbk4j47128-anytype-heart-0.44.0-nightly.20251218.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
