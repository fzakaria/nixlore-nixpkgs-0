From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamcmd: Use stdenvNoCC instead of stdenv
Date: Tue, 31 Mar 2026 01:15:02 +0000
Message-ID: <504765.c4159154505@nixpkgs.nixlore.dev>
In-Reply-To: <504765@nixpkgs.nixlore.dev>
References: <504765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504765#issuecomment-4159154505
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504765`
Commit: [`754b26fbe0ab07b478b92587df8dca11e7e41a99`](https://github.com/NixOS/nixpkgs/commit/754b26fbe0ab07b478b92587df8dca11e7e41a99) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/754b26fbe0ab07b478b92587df8dca11e7e41a99..pull/504765/head))
Merge: [`faef970337e03aadbecb00b091830b69dcdb5c8a`](https://github.com/NixOS/nixpkgs/commit/faef970337e03aadbecb00b091830b69dcdb5c8a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23775610375

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504765-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/27whmbipwfnqv77r1qj5y4w409wlykcz-steam-tui-0.3.0 \
  /nix/store/g68vjfwp20vx9pwd1pshfr2d9a4wcaai-steamcmd-20180104
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504765-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m2np8d8aan210yjn4ngs9s73l6l7bhpl-steamcmd-20180104
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- steam-tui
- steamcmd

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- steamcmd

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
