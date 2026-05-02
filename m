From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alerta: migrate to pyproject
Date: Sat, 02 May 2026 22:11:19 +0000
Message-ID: <515970.c4364830332@nixpkgs.nixlore.dev>
In-Reply-To: <515970@nixpkgs.nixlore.dev>
References: <515970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515970#issuecomment-4364830332
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515970`
Commit: [`d222b746204a90f346e33137e3601a6d75683985`](https://github.com/NixOS/nixpkgs/commit/d222b746204a90f346e33137e3601a6d75683985) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d222b746204a90f346e33137e3601a6d75683985..pull/515970/head))
Merge: [`110151f25077c2897053ba7bb8ea78adccef536b`](https://github.com/NixOS/nixpkgs/commit/110151f25077c2897053ba7bb8ea78adccef536b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25263029489

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515970-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nz0yr7lbp787vhf03lbb3p1gfzdzfk4s-alerta-8.5.3 \
  /nix/store/bjhsjhlzp9mhlj69159fv6b9nbzz3ynd-alerta-8.5.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515970-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n6aqmj0sv7nbqla1p9ikjp4fb2s6lkj8-alerta-8.5.3 \
  /nix/store/i3kcv6f7f2k3f09pzjda2j7zncskdv4h-alerta-8.5.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515970-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x45dn8mpqks5irykcgw1jzdw1ivng98w-alerta-8.5.3 \
  /nix/store/aphz02n35sb6h6c06vg398pnh1hwavim-alerta-8.5.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515970-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vzm1zz202jiw2i8b5q1wgp8dsgv93riq-alerta-8.5.3 \
  /nix/store/bhz95hsg49ifd99pay599xdhbxhjygvn-alerta-8.5.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- alerta
- alerta.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- alerta
- alerta.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- alerta
- alerta.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- alerta
- alerta.dist
