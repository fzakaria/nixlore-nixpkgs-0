From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] python3Packages.hoomd-blue: 2.3.4 -> 6.0.0, unbreak
Date: Thu, 18 Dec 2025 00:57:34 +0000
Message-ID: <471718.c3667800634@nixpkgs.nixlore.dev>
In-Reply-To: <471718@nixpkgs.nixlore.dev>
References: <471718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471718#issuecomment-3667800634
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471718`
Commit: [`16526033056f1eb938211904336692cc3b4a726f`](https://github.com/NixOS/nixpkgs/commit/16526033056f1eb938211904336692cc3b4a726f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16526033056f1eb938211904336692cc3b4a726f..pull/471718/head))
Merge: [`fe0e453d55955372d3f2e8ba4722fffda1d0d45a`](https://github.com/NixOS/nixpkgs/commit/fe0e453d55955372d3f2e8ba4722fffda1d0d45a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20320141668

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471718-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4b737773c89s3cw5jw334hasq6ydvnv0-python3.12-hoomd-blue-6.0.0 \
  /nix/store/rz83jyfv33p2ig4qqnqdf7ncqrpvhab5-python3.13-hoomd-blue-6.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471718-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6s93dl6x2l5018ppmw1zc994rb6g5xd1-python3.12-hoomd-blue-6.0.0 \
  /nix/store/r5cli8hzxxz54w0g124mnak2r94i3c5s-python3.13-hoomd-blue-6.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471718-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y0wllcq1sjmaiq25kxnxqmpjc7y4m6h0-python3.12-hoomd-blue-6.0.0 \
  /nix/store/rwng4ii6wb3nzx1d8brvnzmrm7fjf9hb-python3.13-hoomd-blue-6.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-471718-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5irh66qj340j6fyll8m9y1iabk8nlr5r-python3.12-hoomd-blue-6.0.0 \
  /nix/store/zbxak07lzamj90wgpkbvdiy34apmz1wq-python3.13-hoomd-blue-6.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python312Packages.hoomd-blue
- python313Packages.hoomd-blue
