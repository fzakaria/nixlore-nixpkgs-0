From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-parallel: 1.18.1 -> 1.20.0
Date: Fri, 12 Dec 2025 23:28:31 +0000
Message-ID: <468342.c3648499216@nixpkgs.nixlore.dev>
In-Reply-To: <468342@nixpkgs.nixlore.dev>
References: <468342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468342#issuecomment-3648499216
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 468342`
Commit: [`ffe0a16706fef4b1abc32129dee5610b8132d49a`](https://github.com/NixOS/nixpkgs/commit/ffe0a16706fef4b1abc32129dee5610b8132d49a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ffe0a16706fef4b1abc32129dee5610b8132d49a..pull/468342/head))
Merge: [`07d0ebab7fd77351602c784745118822fd414d29`](https://github.com/NixOS/nixpkgs/commit/07d0ebab7fd77351602c784745118822fd414d29)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20182574139

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468342-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l2xywdqw630zrdr3x6igkcg1l06mk10r-rust-parallel-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-468342-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7lvf8wpl9i1xr2x0kqrnpw4ipszsbda8-rust-parallel-1.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468342-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zhq08g4g231qbbf92jy3nqp7piz3yw3q-rust-parallel-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-468342-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6hm4sgxlwksiy9zbnbbad7173gn4kdm2-rust-parallel-1.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rust-parallel

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rust-parallel

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rust-parallel

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- rust-parallel
