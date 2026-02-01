From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hawkmoth: 0.21.0 -> 0.22.0
Date: Sun, 01 Feb 2026 20:03:43 +0000
Message-ID: <453856.c3831885030@nixpkgs.nixlore.dev>
In-Reply-To: <453856@nixpkgs.nixlore.dev>
References: <453856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453856#issuecomment-3831885030
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453856`
Commit: [`c83e491c7265601e217f7118d49023af610e3d40`](https://github.com/NixOS/nixpkgs/commit/c83e491c7265601e217f7118d49023af610e3d40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c83e491c7265601e217f7118d49023af610e3d40..pull/453856/head))
Merge: [`1f87edca37b3ec408f6f0bdc6a353b739cdf588c`](https://github.com/NixOS/nixpkgs/commit/1f87edca37b3ec408f6f0bdc6a353b739cdf588c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21569076273

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453856-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/35f53689sak3l7ys27xsspsjnwkkr2aj-python3.13-hawkmoth-0.22.0 \
  /nix/store/4qyyrncap41vgbfkghxbbakxzx0h9i95-python3.13-hawkmoth-0.22.0-dist \
  /nix/store/mbxkm3n4s9k4xjc0yh2m1cizd3bclr3y-python3.14-hawkmoth-0.22.0 \
  /nix/store/ssj85qr6nazy2x88i4fa63jlglds7qwj-python3.14-hawkmoth-0.22.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-453856-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l45a6vb00vgnan50rxby9vryamwf7y66-python3.13-hawkmoth-0.22.0 \
  /nix/store/shng834xhm1l279cq9xg02vxv20gr6bw-python3.13-hawkmoth-0.22.0-dist \
  /nix/store/576yf7wxpdiwx1vlrbiilprj5zianryj-python3.14-hawkmoth-0.22.0 \
  /nix/store/zllfji8p1n5dplkwxz9gvg3h64q83fmj-python3.14-hawkmoth-0.22.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453856-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p46z2v4mvqydz3j9q8bdanpb10szf9v5-python3.13-hawkmoth-0.22.0 \
  /nix/store/9fwpr1yhz4gd1517z1dgdbhicfgcbg22-python3.13-hawkmoth-0.22.0-dist \
  /nix/store/rpiqryxv3apjf8ggybyarn7jp2ji8qyj-python3.14-hawkmoth-0.22.0 \
  /nix/store/0c06y6i3gp8kzgd1fr1b8f01par41xfk-python3.14-hawkmoth-0.22.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-453856-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4zw58hzrwvl3hmrd6h53fkvwv04raq57-python3.13-hawkmoth-0.22.0 \
  /nix/store/wmrnznwrcc5ipxsw1fi7f9k1q0hqigji-python3.13-hawkmoth-0.22.0-dist \
  /nix/store/0hn34fdm1ia7bx4h6avzgswn8p4vb50c-python3.14-hawkmoth-0.22.0 \
  /nix/store/l7p2g4f0r5vq5j57h0g1ak1hw21737df-python3.14-hawkmoth-0.22.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.hawkmoth
- python313Packages.hawkmoth.dist
- python314Packages.hawkmoth
- python314Packages.hawkmoth.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.hawkmoth
- python313Packages.hawkmoth.dist
- python314Packages.hawkmoth
- python314Packages.hawkmoth.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hawkmoth
- python313Packages.hawkmoth.dist
- python314Packages.hawkmoth
- python314Packages.hawkmoth.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hawkmoth
- python313Packages.hawkmoth.dist
- python314Packages.hawkmoth
- python314Packages.hawkmoth.dist
