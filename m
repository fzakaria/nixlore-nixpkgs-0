From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] vhd2vl: 0-unstable-2022-12-26 -> 0-unstable-2026-02-16
Date: Sat, 30 May 2026 01:41:48 +0000
Message-ID: <525786.c4581198776@nixpkgs.nixlore.dev>
In-Reply-To: <525786@nixpkgs.nixlore.dev>
References: <525786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525786#issuecomment-4581198776
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#525786](https://github.com/NixOS/nixpkgs/pull/525786)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525786`
Commit: [`33e4891035a1ebf32a732ff45be62c332dc102c8`](https://github.com/NixOS/nixpkgs/commit/33e4891035a1ebf32a732ff45be62c332dc102c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/33e4891035a1ebf32a732ff45be62c332dc102c8..pull/525786/head))
Merge: [`d426f8675251b8fb23658811fcbfa2dfab247538`](https://github.com/NixOS/nixpkgs/commit/d426f8675251b8fb23658811fcbfa2dfab247538)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26670658590

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525786-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xb9kwffa8cwziihpkpm96lhplqf6jzlw-vhd2vl-0-unstable-2026-02-16
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525786-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dwn6jjk5x52y835j7lylwzcp1y120fxy-vhd2vl-0-unstable-2026-02-16
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525786-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/zq67q0lbwf2m5758c2rncggrzmg2k7p1-vhd2vl-0-unstable-2026-02-16
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vhd2vl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vhd2vl

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vhd2vl
