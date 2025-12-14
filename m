From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] google-chrome: 143.0.7499.40 -> 143.0.7499.109
Date: Sun, 14 Dec 2025 03:29:10 +0000
Message-ID: <470591.c3650149384@nixpkgs.nixlore.dev>
In-Reply-To: <470591@nixpkgs.nixlore.dev>
References: <470591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470591#issuecomment-3650149384
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470591`
Commit: [`a3d8b796b400a7caf0a19a3e986e5d6c5622b495`](https://github.com/NixOS/nixpkgs/commit/a3d8b796b400a7caf0a19a3e986e5d6c5622b495) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3d8b796b400a7caf0a19a3e986e5d6c5622b495..pull/470591/head))
Merge: [`490521384a08d4d5e3354f62bc1ded632ed3aa21`](https://github.com/NixOS/nixpkgs/commit/490521384a08d4d5e3354f62bc1ded632ed3aa21)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20201944315

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470591-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gv98bqzlhkjwg42yvsqmv4wmh797dxr7-google-chrome-143.0.7499.109 \
  /nix/store/fsw1g9qraj9gdaj7g27n4rp0yxwlv4br-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470591-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qficc1zczbniv39l3j50q33a9sazjwj8-google-chrome-143.0.7499.110 \
  /nix/store/wn00vknszaa3q02j957xx2qh6ln4nj8s-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470591-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/023fgxkgrrfmhs41xwvhizi8p6d0vdn6-google-chrome-143.0.7499.110 \
  /nix/store/jgkws176f81sfqicbg5l75awaapyiq3s-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
