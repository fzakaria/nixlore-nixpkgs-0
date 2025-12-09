From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] naja: 0.2.12 -> 0.2.13
Date: Tue, 09 Dec 2025 00:16:54 +0000
Message-ID: <469126.c3629606022@nixpkgs.nixlore.dev>
In-Reply-To: <469126@nixpkgs.nixlore.dev>
References: <469126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469126#issuecomment-3629606022
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469126`
Commit: [`f2e2964edec079a1149c431c870413dc1ff9fc19`](https://github.com/NixOS/nixpkgs/commit/f2e2964edec079a1149c431c870413dc1ff9fc19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f2e2964edec079a1149c431c870413dc1ff9fc19..pull/469126/head))
Merge: [`25d9003827c8f1f4d5fca8262c4aeaa29009d449`](https://github.com/NixOS/nixpkgs/commit/25d9003827c8f1f4d5fca8262c4aeaa29009d449)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20047193615

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469126-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3hrwlz5s4dsqz5zdpaicl8fvviy3q3pd-naja-0.2.13 \
  /nix/store/c01s0jpxkz5wxxy7fgpm7zhmpym6n8xw-naja-0.2.13-dev \
  /nix/store/d9254cq6lwkiikh4jqaclfkjyv1g7g7v-naja-0.2.13-lib
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469126-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l4bdx6d9k2zm796wrnkrkn62dw50cxs0-naja-0.2.13 \
  /nix/store/qyzljhr28m2bzfyqd53nyy7cb8n5w8g6-naja-0.2.13-dev \
  /nix/store/xwfbp0ghzbscf9im3wj48vg2rqphl2ms-naja-0.2.13-lib
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469126-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3fcr86pmf3x9l36xqqb9c7dh9yfd9284-naja-0.2.13 \
  /nix/store/id1ss4gpqpmivdab5f5awci75vaann9s-naja-0.2.13-dev \
  /nix/store/iiq8wmnbsmaxrk3sy9ir19yxxagznqvk-naja-0.2.13-lib
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469126-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ax8mbdaj569wdi7lp9lqh69zixs21gi0-naja-0.2.13 \
  /nix/store/wds3p8yj2x0lsyp0c7cm2qgsr8a93h5b-naja-0.2.13-dev \
  /nix/store/al5xrsirc0ivzch9bpddnviag011izas-naja-0.2.13-lib
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- naja
- naja.dev
- naja.lib
