From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retrofe: fix build
Date: Tue, 24 Mar 2026 00:50:47 +0000
Message-ID: <502880.c4114665569@nixpkgs.nixlore.dev>
In-Reply-To: <502880@nixpkgs.nixlore.dev>
References: <502880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502880#issuecomment-4114665569
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502880`
Commit: [`e2769e2fda9e541999120fffdeaebd03dc2cb951`](https://github.com/NixOS/nixpkgs/commit/e2769e2fda9e541999120fffdeaebd03dc2cb951) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2769e2fda9e541999120fffdeaebd03dc2cb951..pull/502880/head))
Merge: [`9b97a60df798fad584ba4db0d373f6efbe6e9728`](https://github.com/NixOS/nixpkgs/commit/9b97a60df798fad584ba4db0d373f6efbe6e9728)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467560306

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rwmz1r40z71c473a7rmz91l41vgqkcbg-retrofe-0.10.31
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7s7maci1fqwcxd28s77ay3kysxn80dhy-retrofe-0.10.31
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- retrofe

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- retrofe
