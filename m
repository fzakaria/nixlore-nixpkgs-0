From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fusesoc: 2.2.1 -> 2.4.5; enable tests
Date: Sun, 04 Jan 2026 21:03:59 +0000
Message-ID: <476946.c3708424053@nixpkgs.nixlore.dev>
In-Reply-To: <476946@nixpkgs.nixlore.dev>
References: <476946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476946#issuecomment-3708424053
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476946`
Commit: [`917e0d9628e96728e18cebf5524eff0cd150ff01`](https://github.com/NixOS/nixpkgs/commit/917e0d9628e96728e18cebf5524eff0cd150ff01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/917e0d9628e96728e18cebf5524eff0cd150ff01..pull/476946/head))
Merge: [`4c75a7ff8dbc739e6e909e99c2726fff11fe766f`](https://github.com/NixOS/nixpkgs/commit/4c75a7ff8dbc739e6e909e99c2726fff11fe766f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20699023051

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476946-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/c65m8dv72y1n3yv98n52hr9pc39qv2j2-fusesoc-2.4.5 \
  /nix/store/srjh8c2gsc6bakv9xlbarlq6iy1pb1qz-fusesoc-2.4.5-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476946-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1gaiy2l626lw86zpy97ymv8hvpv3vysn-fusesoc-2.4.5 \
  /nix/store/ifhmr7kmkq36i7svvj3phrlbf6lqxl3p-fusesoc-2.4.5-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476946-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n2f4v2srvvnav96pr9r2xdrmh92zn31c-fusesoc-2.4.5 \
  /nix/store/hl1rm7wrdrklrs8qhjjz8n3s4c876zj6-fusesoc-2.4.5-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fusesoc
- fusesoc.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fusesoc
- fusesoc.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- fusesoc
- fusesoc.dist
