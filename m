From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] ifstate: 2.2.2 -> 2.2.3
Date: Sun, 07 Dec 2025 14:36:55 +0000
Message-ID: <468692.c3622250605@nixpkgs.nixlore.dev>
In-Reply-To: <468692@nixpkgs.nixlore.dev>
References: <468692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468692#issuecomment-3622250605
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468692`
Commit: [`3c990207bbca84de559418da0dd76613a6505d97`](https://github.com/NixOS/nixpkgs/commit/3c990207bbca84de559418da0dd76613a6505d97) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c990207bbca84de559418da0dd76613a6505d97..pull/468692/head))
Merge: [`2bdd5ee7f0b7d46214002454cfc9597eec032a22`](https://github.com/NixOS/nixpkgs/commit/2bdd5ee7f0b7d46214002454cfc9597eec032a22)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20005696953

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468692-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2r6dxmca5l937a3apr2c687b22c8hrrx-ifstate-2.2.3 \
  /nix/store/7xxfmg701qghk1wcb6fg9psac9nlh992-ifstate-2.2.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468692-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1b6ff6pvxsxsf29h1fms965vdwglkvqn-ifstate-2.2.3 \
  /nix/store/0yhsnrjqn6q09zckv5845cw6p7fcayjb-ifstate-2.2.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ifstate
- ifstate.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ifstate
- ifstate.dist
