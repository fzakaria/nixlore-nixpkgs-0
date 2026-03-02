From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commafeed: 6.2.0 -> 7.0.0
Date: Mon, 02 Mar 2026 22:55:40 +0000
Message-ID: <492912.c3987461237@nixpkgs.nixlore.dev>
In-Reply-To: <492912@nixpkgs.nixlore.dev>
References: <492912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492912#issuecomment-3987461237
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492912`
Commit: [`393fa89fd273bfb016666a42ac3aa32396689370`](https://github.com/NixOS/nixpkgs/commit/393fa89fd273bfb016666a42ac3aa32396689370) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/393fa89fd273bfb016666a42ac3aa32396689370..pull/492912/head))
Merge: [`2416d527724f8195096451f6c12abbbb683c6166`](https://github.com/NixOS/nixpkgs/commit/2416d527724f8195096451f6c12abbbb683c6166)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22599377261

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492912-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/j9ljs98wz9mlg9z1v28xq14srppz7vqw-commafeed-7.0.0 \
  /nix/store/dbs1ckn2ncwg09mi38djs6rldrcvgsdd-nixpkgs-manual-26.05
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-492912-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nz1l2wl1cywzwpclzzyf0yyd75f8rnqy-nixpkgs-manual-26.05
```
---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 2 packages built:

- commafeed
- nixpkgs-manual

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- commafeed

  :white_check_mark: 1 package built:

- nixpkgs-manual
