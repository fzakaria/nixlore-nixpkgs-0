From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.92.0 -> 2.93.0
Date: Wed, 27 May 2026 22:24:29 +0000
Message-ID: <525026.c4559146242@nixpkgs.nixlore.dev>
In-Reply-To: <525026@nixpkgs.nixlore.dev>
References: <525026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525026#issuecomment-4559146242
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 525026`
Commit: [`3b0e4f9cbdbddc848cab70d0849dc7c9e3dcef51`](https://github.com/NixOS/nixpkgs/commit/3b0e4f9cbdbddc848cab70d0849dc7c9e3dcef51) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3b0e4f9cbdbddc848cab70d0849dc7c9e3dcef51..pull/525026/head))
Merge: [`ccd67c54a6208520e9c55d9df39173d089c876c2`](https://github.com/NixOS/nixpkgs/commit/ccd67c54a6208520e9c55d9df39173d089c876c2)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26541056872

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525026-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6vy63rlvvdavlfib9fyim4mf595jj5dh-gh-contribs-0.10.1 \
  /nix/store/ky2xg9i2dp7plirz3irv3pqjv2s8894f-gh-f-1.9.0 \
  /nix/store/2f85a5k9l7w9lvs094wrqxj8ysdhdxkx-gh-notify-0-unstable-2024-08-01 \
  /nix/store/m7s2i1r4r8fg3y3djij0ri9ks4y09pzp-gh-signoff-0.2.1 \
  /nix/store/fxvyz1dx5wp87qgbd6dfkmqqb4fypm3b-gh-2.93.0 \
  /nix/store/44w52vjpbwbkrjf2a0j0ym6xhsj0bb0i-gitfetch-1.3.3 \
  /nix/store/5jpy8bq3c28hg2kmbkra8a8wdxp3c3lb-gitfetch-1.3.3-dist \
  /nix/store/r8x4q519x69si7p41ppq8wlzr57hhhd1-gsd-3.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-525026-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1lc9qaiyrpyrk4l3r451msli62wa6im4-gh-2.93.0 \
  /nix/store/nlb99aah1qrx1skg6l1akm6j7gffgnby-gh-contribs-0.10.1 \
  /nix/store/8nslknj6xfqkfn1sgg6ax0cajw15bnlw-gh-f-1.9.0 \
  /nix/store/y5y7m2hiq7ig70cjll9mndgmp956sh40-gh-notify-0-unstable-2024-08-01 \
  /nix/store/fz92rlr0q5g09dpprmz5ixg8y58nwmwp-gh-signoff-0.2.1 \
  /nix/store/ql0snwhhwqaax7d4zf9yi81cwbix5wl6-gitfetch-1.3.3 \
  /nix/store/ardzcgvhmk5b00z7yyyf6npk0hin1qw5-gitfetch-1.3.3-dist \
  /nix/store/7k1vlxzcafg5k6mbws81m0rh9az9qy4l-gsd-3.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525026-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1gfcf6g0c4h6c2ff0xh9z9zblxzzvmj8-gh-contribs-0.10.1 \
  /nix/store/xs8r8195pvdrc0lcxnnkpjv02bil2zgx-gh-f-1.9.0 \
  /nix/store/h5jxd1bnzh60m0fhxz3p48jqgshs382k-gh-notify-0-unstable-2024-08-01 \
  /nix/store/h110b95qw0msb1mlh4zf2bck46q7bh2v-gh-signoff-0.2.1 \
  /nix/store/giwixml54fx65khz0dkwk1k6pa2rvdb4-gh-2.93.0 \
  /nix/store/1ygf70y9l58svfszq9vkf1cvldls1hb6-gitfetch-1.3.3 \
  /nix/store/nzviqica4i0na8jn2w60nk7j6wqvhwxf-gitfetch-1.3.3-dist \
  /nix/store/pgpngzb8zd4swipi11nr13ly8pz5b9qf-gsd-3.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-525026-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p7wwwbqc7s50l4z2jgk42hynw15cmwx6-gh-2.93.0 \
  /nix/store/v0xilxnjsnhdkxp2pnwgdgmwnh2hygb5-gh-contribs-0.10.1 \
  /nix/store/sipjjrk6q2wnidhjpbxdpn9yslrarf11-gh-f-1.9.0 \
  /nix/store/5b28mp8v084cn75jk0iznmw9807z8hz6-gh-notify-0-unstable-2024-08-01 \
  /nix/store/xpg2ig2phyxlga7l2v6781lirji259g8-gh-signoff-0.2.1 \
  /nix/store/m1gypb4q6njaxxgn6adks6gkwd5a7466-gitfetch-1.3.3 \
  /nix/store/p8rk9aamsa5ymqiymq2bj2zrqk6z882l-gitfetch-1.3.3-dist \
  /nix/store/gh0q3p6w11iqy5a07p5lskvx92mf39fp-gsd-3.0.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gsd

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gsd

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gsd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gsd
