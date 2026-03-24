From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emiluaPlugins.tdlib: fix build
Date: Tue, 24 Mar 2026 01:01:16 +0000
Message-ID: <502863.c4114694548@nixpkgs.nixlore.dev>
In-Reply-To: <502863@nixpkgs.nixlore.dev>
References: <502863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502863#issuecomment-4114694548
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502863`
Commit: [`3b2afbe094bf3cb254a211288ebbb23e68acacb1`](https://github.com/NixOS/nixpkgs/commit/3b2afbe094bf3cb254a211288ebbb23e68acacb1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b2afbe094bf3cb254a211288ebbb23e68acacb1..pull/502863/head))
Merge: [`32d3145b84b61f709f39c727ad9e1a0febc57f88`](https://github.com/NixOS/nixpkgs/commit/32d3145b84b61f709f39c727ad9e1a0febc57f88)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467469763

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502863-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sfs1xqsg53wsksz15kal983yfkjn4z0n-emilua-tdlib-1.0.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502863-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6ylzkb0k4fcz9lnbab4ipl93kbrz42zf-emilua-tdlib-1.0.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- emiluaPlugins.tdlib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- emiluaPlugins.tdlib

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
