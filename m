From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azahar: 2124.3 -> 2125.0.1, switch to fetchFromGitHub
Date: Sun, 29 Mar 2026 02:45:36 +0000
Message-ID: <504220.c4149283662@nixpkgs.nixlore.dev>
In-Reply-To: <504220@nixpkgs.nixlore.dev>
References: <504220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504220#issuecomment-4149283662
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504220`
Commit: [`52ab97554e7a074b1858deeda5e195819898825d`](https://github.com/NixOS/nixpkgs/commit/52ab97554e7a074b1858deeda5e195819898825d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52ab97554e7a074b1858deeda5e195819898825d..pull/504220/head))
Merge: [`87e19833682683e67c8c893c3bdff17ed970610a`](https://github.com/NixOS/nixpkgs/commit/87e19833682683e67c8c893c3bdff17ed970610a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23699397090

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504220-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/46nlfnknc25dd6y7a4i50bh7lc76b13v-azahar-2125.0.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504220-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w8l7fi541bwwywg4093mnvpc4p9782ch-azahar-2125.0.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504220-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hgzykq096nny3n8smbfkjhv1yjb1alsk-azahar-2125.0.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-504220-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gnjj9wb9rrqivl8bwgrmcpbzb6ql77h1-azahar-2125.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- azahar

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- azahar

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- azahar
