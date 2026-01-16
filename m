From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fvm: 4.0.0 -> 4.0.5
Date: Fri, 16 Jan 2026 23:51:35 +0000
Message-ID: <460383.c3762243653@nixpkgs.nixlore.dev>
In-Reply-To: <460383@nixpkgs.nixlore.dev>
References: <460383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460383#issuecomment-3762243653
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 460383`
Commit: [`c4930429feef2fe6beeab0756f515b0bef3b926e`](https://github.com/NixOS/nixpkgs/commit/c4930429feef2fe6beeab0756f515b0bef3b926e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c4930429feef2fe6beeab0756f515b0bef3b926e..pull/460383/head))
Merge: [`586c9a283c2c88b5f8827ae4ced591e90dbc9c87`](https://github.com/NixOS/nixpkgs/commit/586c9a283c2c88b5f8827ae4ced591e90dbc9c87)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21084343470

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460383-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/02dhjg668lwxx0yfqb9ycnjbrqfzv7v1-fvm-4.0.5 \
  /nix/store/qhzkx2bp2ihzc6zmcd409jgiv8l2mcd1-fvm-4.0.5-pubcache
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-460383-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0gh4ia8hsbfjxj31nb80k840d9mvlmzv-fvm-4.0.5 \
  /nix/store/pr0ll6p3ycdq4v54yn91qcjlgip37wwv-fvm-4.0.5-pubcache
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460383-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ddz920v931wj3m8b643kwpp2maba3dh3-fvm-4.0.5 \
  /nix/store/ggx8ccr0ra80xzfq7gs58k3rl4fb6w4v-fvm-4.0.5-pubcache
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-460383-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yn0ik3asb7ra933bqrd8i0jjrcmfryvx-fvm-4.0.5 \
  /nix/store/4jfx4yal799p1v3mb0jkdawcn64cfm57-fvm-4.0.5-pubcache
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- fvm
- fvm.pubcache

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- fvm
- fvm.pubcache

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fvm
- fvm.pubcache

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- fvm
- fvm.pubcache
