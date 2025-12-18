From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] notesnook: 3.2.4 -> 3.3.5
Date: Thu, 18 Dec 2025 23:07:47 +0000
Message-ID: <471509.c3672638541@nixpkgs.nixlore.dev>
In-Reply-To: <471509@nixpkgs.nixlore.dev>
References: <471509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471509#issuecomment-3672638541
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471509`
Commit: [`53536a01ef8353d361484e191a6b6bf4cd1b76d7`](https://github.com/NixOS/nixpkgs/commit/53536a01ef8353d361484e191a6b6bf4cd1b76d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/53536a01ef8353d361484e191a6b6bf4cd1b76d7..pull/471509/head))
Merge: [`7cf347bdd0d48527d7ee06826732e34ad20fa290`](https://github.com/NixOS/nixpkgs/commit/7cf347bdd0d48527d7ee06826732e34ad20fa290)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20353965598

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471509-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5z1f31fnv2yf67y54d0bzhiypchfrp1v-notesnook-3.3.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471509-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1p49fx8pkiwbfpldhzmkkyfmzwnpmlqk-notesnook-3.3.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471509-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d2vrqvhj8m3h6x19inlq1b3czh6rhiwj-notesnook-3.3.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471509-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1xziw0yl41vj3s1il93l296mdm2xcwdb-notesnook-3.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- notesnook

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notesnook

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- notesnook
