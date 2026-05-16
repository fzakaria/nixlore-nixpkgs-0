From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: modernize
Date: Sat, 16 May 2026 09:12:22 +0000
Message-ID: <520748.c4466427094@nixpkgs.nixlore.dev>
In-Reply-To: <520748@nixpkgs.nixlore.dev>
References: <520748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520748#issuecomment-4466427094
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520748`
Commit: [`1c29db7cdbb792b04785ed25d034e3a2c2093c3e`](https://github.com/NixOS/nixpkgs/commit/1c29db7cdbb792b04785ed25d034e3a2c2093c3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1c29db7cdbb792b04785ed25d034e3a2c2093c3e..pull/520748/head))
Merge: [`5212dd43a2427c7f0e6b0b80234e0b77f7d81b41`](https://github.com/NixOS/nixpkgs/commit/5212dd43a2427c7f0e6b0b80234e0b77f7d81b41)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/25957440124

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520748-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/ch3fv8ngdsaiizxdhh8ni39a8qipxf6p-gh-contribs-0.10.1 \
  /nix/store/yva6w96h27xj6bxixqyasf950rpj43fw-gh-f-1.9.0 \
  /nix/store/bn2vbkx2db388j5ywfa28g4yfz0y5vcm-gh-notify-0-unstable-2024-08-01 \
  /nix/store/nds2l40f6p5b324w75iznz5z5jwmkb62-gh-signoff-0.2.1 \
  /nix/store/lsb6nlb51prl620y1hyn1dg0y2nd476s-gh-2.92.0 \
  /nix/store/w0pcqn9hzi78avbhpqn4diil8bsfymjm-gitfetch-1.3.3 \
  /nix/store/bif6wm42nckj5xb51cp025kfy1a5hhc6-gitfetch-1.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520748-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/qw9n0av5bhfzna77vkd2mji1dfhl7hhh-gh-2.92.0 \
  /nix/store/smfq1r7j1nw7bqy302qxa914gwxp5d0f-gh-contribs-0.10.1 \
  /nix/store/mg0ikcfg5afd1lfdzlk9r18z904rr481-gh-f-1.9.0 \
  /nix/store/qqa7icf20rl12aj1qx5xcp35wlnzscwm-gh-notify-0-unstable-2024-08-01 \
  /nix/store/qgm5dj6r33rwj2ixrykm41b811m2rfq8-gh-signoff-0.2.1 \
  /nix/store/xbgqvn81y87q35cyi9kmbcbbgfkc9l5c-gitfetch-1.3.3 \
  /nix/store/88krp0ing8adxj4l2kvzxqp614jmbp3f-gitfetch-1.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520748-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lh9qilgxhi3x4szv5i52k0814110cqy4-gh-contribs-0.10.1 \
  /nix/store/v7hfpj994c74c5qs5nkrrd30nvxsfjap-gh-f-1.9.0 \
  /nix/store/ldxpxlfdc1rljcmnggl076mdigpjlaqb-gh-notify-0-unstable-2024-08-01 \
  /nix/store/3bkwh66jnvdsihcjl4xff84x13gvj19k-gh-signoff-0.2.1 \
  /nix/store/837nnal9mj0pjsczqww3hla06x7mv4kh-gh-2.92.0 \
  /nix/store/aj54556d4bhlg88idv4mjvjq3zayi586-gitfetch-1.3.3 \
  /nix/store/caiyy664js1292s65ycc8im81gyd9n51-gitfetch-1.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-520748-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/xhvb649slb9rd0ps253s4jkpsx3fkvk1-gh-2.92.0 \
  /nix/store/x3g15l0n7ml5l6wqbs07r89s51gmprz7-gh-contribs-0.10.1 \
  /nix/store/64dc6n3q9d4n20fifmpnzspbaspra1jb-gh-f-1.9.0 \
  /nix/store/fc7z07ngzli1i9j1z83jrrb4xan8gsn4-gh-notify-0-unstable-2024-08-01 \
  /nix/store/xrl8chmcxlkgvwa3kyd6y95djmj804sz-gh-signoff-0.2.1 \
  /nix/store/licqhbyhslvg0h6wj675c6h60xw2qgbv-gitfetch-1.3.3 \
  /nix/store/80xvrswdp81cawqh5pgix8jdl41a5sc7-gitfetch-1.3.3-dist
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
- gitfetch.dist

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
- gitfetch.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- ghui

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

  :x: 1 package failed to build:

- ghui

  :white_check_mark: 7 packages built:

- gh (github-cli)
- gh-contribs
- gh-f
- gh-notify
- gh-signoff
- gitfetch
- gitfetch.dist
