From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.87.2 -> 2.87.3
Date: Wed, 25 Feb 2026 00:44:09 +0000
Message-ID: <493858.c3955650761@nixpkgs.nixlore.dev>
In-Reply-To: <493858@nixpkgs.nixlore.dev>
References: <493858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493858#issuecomment-3955650761
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 493858`
Commit: [`7168aba5148eaa03b8ea3d1b6edf4e0133e82d09`](https://github.com/NixOS/nixpkgs/commit/7168aba5148eaa03b8ea3d1b6edf4e0133e82d09) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7168aba5148eaa03b8ea3d1b6edf4e0133e82d09..pull/493858/head))
Merge: [`dda500ee94c5753d0e7d5d0467fdc4824c38b260`](https://github.com/NixOS/nixpkgs/commit/dda500ee94c5753d0e7d5d0467fdc4824c38b260)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22376486474

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493858-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/842k7pn507pw6gpvkzfz0cpfcvdwralb-gh-contribs-0.10.1 \
  /nix/store/icqyi49hvbmd8z9vyqziir769ds71y7z-gh-f-1.9.0 \
  /nix/store/mc6v2jdgfigbjppvqldjim79bzvs3mdp-gh-notify-0-unstable-2024-08-01 \
  /nix/store/shpwzz85xhmain9jv6ky3bvansjn4jb6-gh-signoff-0.2.1 \
  /nix/store/x0nqj95k7dbxw4d1vvsckqgl6lhmxhf1-gh-2.87.3 \
  /nix/store/isbccljmlwhcdr4s8inl9gp2kx2agz8b-gitfetch-1.3.2 \
  /nix/store/dya8pdrm6p9q4wkvcz549cn2p04wwzra-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-493858-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/arwzxdy2ba1p4ak0b55ln1a5xvxdws4c-gh-2.87.3 \
  /nix/store/rrkzyq65rzpj2b35w4mvvg09agl7yywr-gh-contribs-0.10.1 \
  /nix/store/hihmqhp99w1f6lzkgx0xzv28f8anmhzs-gh-f-1.9.0 \
  /nix/store/xbcqf8c4j2d4sz12vpqpqq5vqymsv2iq-gh-notify-0-unstable-2024-08-01 \
  /nix/store/5999n54lzr759dw2rh8mrrgws3k36i31-gh-signoff-0.2.1 \
  /nix/store/phcdsrkgyiqkza9gp9lfzip83czxy7bz-gitfetch-1.3.2 \
  /nix/store/si383ncmfncl1005h9d9gsa7s1j9zphz-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493858-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qwqpl8hwsqy9bqnj6y79k10sq9bpdr1n-gh-contribs-0.10.1 \
  /nix/store/swsb018c47z0lx3z8irr6073wd6zr73z-gh-f-1.9.0 \
  /nix/store/x42l6a9vhdq2fckk4r9ybj4a4aqabink-gh-notify-0-unstable-2024-08-01 \
  /nix/store/d0p0mlcmvnz7lv67xkm5ck1v6sl374x6-gh-signoff-0.2.1 \
  /nix/store/b7cbk3r89jy5xgcvyd5nf087bbyljl9v-gh-2.87.3 \
  /nix/store/4rd0p4316y7ysvdw650rsryx1k3p2b40-gitfetch-1.3.2 \
  /nix/store/z0z3lscw2v76xj0m96wbijiw99fi9lxf-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-493858-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gkpngbiz6fys2nsxgxcd454j4ph78wxb-gh-2.87.3 \
  /nix/store/a0wgvrb7a5pj5fdy4vmf02lvfijbf5lw-gh-contribs-0.10.1 \
  /nix/store/qb0zfxb5ja8ysxvkbwqm9yfrxpqj0j13-gh-f-1.9.0 \
  /nix/store/715cdfjmc5djg6v3hrhi6j2x00gssbda-gh-notify-0-unstable-2024-08-01 \
  /nix/store/xh379zsvavdgxfs9hkwdndsdvxlh0kq7-gh-signoff-0.2.1 \
  /nix/store/rw7vavsmv83pv21fzfi9w7ys1jnfi9a8-gitfetch-1.3.2 \
  /nix/store/xi0vn4k5wb25r1hrvbnkryyvlfj1gas8-gitfetch-1.3.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist
