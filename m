From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-datemath: disable failing test
Date: Sun, 03 May 2026 23:01:02 +0000
Message-ID: <515951.c4367391648@nixpkgs.nixlore.dev>
In-Reply-To: <515951@nixpkgs.nixlore.dev>
References: <515951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515951#issuecomment-4367391648
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515951`
Commit: [`9c19757fc28e3104ab609939c59294bfd65218d7`](https://github.com/NixOS/nixpkgs/commit/9c19757fc28e3104ab609939c59294bfd65218d7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c19757fc28e3104ab609939c59294bfd65218d7..pull/515951/head))
Merge: [`a7c5c2dce86f06f20265734c76d0238e0ead234e`](https://github.com/NixOS/nixpkgs/commit/a7c5c2dce86f06f20265734c76d0238e0ead234e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25293208413

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515951-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/05bd9rq64mx42n50kp1pvswvv6cardxa-python3.13-python-datemath-3.0.3 \
  /nix/store/8m53cbkzjpqpvrhm7f4zr9rky3c15rp0-python3.13-python-datemath-3.0.3-dist \
  /nix/store/pcm346wm9jg1fy5gbx656xq72qcjhyx8-python3.14-python-datemath-3.0.3 \
  /nix/store/0svw1cw4vmgdwmcgb2q5r60pv6xlgml0-python3.14-python-datemath-3.0.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515951-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pnh7v0099nqnfz83yzxd6srr8fkm354r-python3.13-python-datemath-3.0.3 \
  /nix/store/6s1i3b2xx8f6fjbjdab8qafgbyymg5b4-python3.13-python-datemath-3.0.3-dist \
  /nix/store/ny0z2xydbnnhshrl2fckdcc1wxz6813n-python3.14-python-datemath-3.0.3 \
  /nix/store/kzjabxb0w221gw1d5l4x2cg63yn377yz-python3.14-python-datemath-3.0.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515951-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6818mgh9fba6hap9bxkl88s3q36c59y7-python3.13-python-datemath-3.0.3 \
  /nix/store/y0zjqi4m0b8fcq4f4dhx34rmmlmkyjb3-python3.13-python-datemath-3.0.3-dist \
  /nix/store/j4fn4x71kjk1ifrx12nzigsqrn6iavaz-python3.14-python-datemath-3.0.3 \
  /nix/store/aggimg02r4ma6jy8cfj6vhj0gcrrjv18-python3.14-python-datemath-3.0.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515951-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/51d50yq6fh06wxxcd0yl7h8v58fhkl5m-python3.13-python-datemath-3.0.3 \
  /nix/store/kh359q8vk3givypd3gm9z03rbk3g86sj-python3.13-python-datemath-3.0.3-dist \
  /nix/store/qhd34m3qb4v690i7fvkwplvs8c5ycy80-python3.14-python-datemath-3.0.3 \
  /nix/store/scgmv15rv3ir7pwb2idnzphvpnjrk1h4-python3.14-python-datemath-3.0.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-datemath
- python313Packages.python-datemath.dist
- python314Packages.python-datemath
- python314Packages.python-datemath.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.python-datemath
- python313Packages.python-datemath.dist
- python314Packages.python-datemath
- python314Packages.python-datemath.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-datemath
- python313Packages.python-datemath.dist
- python314Packages.python-datemath
- python314Packages.python-datemath.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.python-datemath
- python313Packages.python-datemath.dist
- python314Packages.python-datemath
- python314Packages.python-datemath.dist
