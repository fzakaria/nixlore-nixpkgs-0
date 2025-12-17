From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] google-chrome: 143.0.7499.109 -> 143.0.7499.146
Date: Wed, 17 Dec 2025 02:03:25 +0000
Message-ID: <471525.c3663304343@nixpkgs.nixlore.dev>
In-Reply-To: <471525@nixpkgs.nixlore.dev>
References: <471525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471525#issuecomment-3663304343
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471525`
Commit: [`2efa8bab0e8018b30f227ccb5b101775ba27fe8b`](https://github.com/NixOS/nixpkgs/commit/2efa8bab0e8018b30f227ccb5b101775ba27fe8b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2efa8bab0e8018b30f227ccb5b101775ba27fe8b..pull/471525/head))
Merge: [`1b7d1d6224c282d56a3972eb94d787085323aaa0`](https://github.com/NixOS/nixpkgs/commit/1b7d1d6224c282d56a3972eb94d787085323aaa0)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20288971980

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471525-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/q8x9977jvvwaknw1hjgf5izn6jdzkv4s-google-chrome-143.0.7499.146 \
  /nix/store/j2daaz7011llcgpmlzh24c4x8z5lk044-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471525-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3vl61r0w41wpbzih1fqh1scq0zjdv281-google-chrome-143.0.7499.147 \
  /nix/store/kabivzgm5hzjlmj2n7k38682hs01p9gf-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471525-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nyll8xn7x8hrd9yzh1daiy43dbkdi8c0-google-chrome-143.0.7499.147 \
  /nix/store/cn9gcnwsjw402jvbg6gj9sq0l4f01k7s-netflix-via-google-chrome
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
