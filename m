From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.85.0 -> 2.86.0
Date: Wed, 21 Jan 2026 22:18:11 +0000
Message-ID: <482409.c3781410841@nixpkgs.nixlore.dev>
In-Reply-To: <482409@nixpkgs.nixlore.dev>
References: <482409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482409#issuecomment-3781410841
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 482409`
Commit: [`6c8eefec604f137e524e5448c7c5f8687092abc9`](https://github.com/NixOS/nixpkgs/commit/6c8eefec604f137e524e5448c7c5f8687092abc9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c8eefec604f137e524e5448c7c5f8687092abc9..pull/482409/head))
Merge: [`b33c3b74b9e696407e5a82a5db5ffa635b1a90c3`](https://github.com/NixOS/nixpkgs/commit/b33c3b74b9e696407e5a82a5db5ffa635b1a90c3)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21227453113

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482409-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2qwpjy8fmhdsg8irzqw7z5fraqcgmqyx-gh-contribs-0.10.1 \
  /nix/store/vy8w2yb3kan9kgg5hdn355rgpdg2lsa2-gh-f-1.9.0 \
  /nix/store/7vrvih8aksh4i2jb03xadssbgly1c3yk-gh-notify-0-unstable-2024-08-01 \
  /nix/store/rwskfmmvngjpwq24qwaw8rj7vpin9l42-gh-signoff-0.2.1 \
  /nix/store/8xsbb2n7mjwzrn0ip3kynja09455ym2h-gh-2.86.0 \
  /nix/store/w8mkz03gla9wkn3bfq4fjsh1id4ds3lm-gitfetch-1.3.2 \
  /nix/store/ph829z5mlcsmz9140r7yp9xx1gvkpicg-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-482409-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7mp116g1v316b2k4aqsk5icycrgh3zwv-gh-2.86.0 \
  /nix/store/4hzjf8jrddg5gv7z1vgb7q1agk8lk38b-gh-contribs-0.10.1 \
  /nix/store/zvpnd8i2crmrjnmdfrql62ib51sa3hqd-gh-f-1.9.0 \
  /nix/store/r5qwhrn0xagffrqh1fj83gpv3iv2953l-gh-notify-0-unstable-2024-08-01 \
  /nix/store/xw156rryayp1ypxaqqq9dv90kvpm4zka-gh-signoff-0.2.1 \
  /nix/store/nr5xxwc57jacpx7r4sznwfqivpqi2n2x-gitfetch-1.3.2 \
  /nix/store/1wh394sxm9hc1pdb26mb17hy39cg3vxs-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482409-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/42zm80id9641kw7dbaafxlslbs0xg2v8-gh-contribs-0.10.1 \
  /nix/store/6kfvh31vbrx2cnbz8rlyvgmic9d8ixgl-gh-f-1.9.0 \
  /nix/store/ik2s96bwdzxpi9xsly1z4dni1sz7lv6i-gh-notify-0-unstable-2024-08-01 \
  /nix/store/1nh7b0ja7k434p4s41z7yhrpas1z6yvb-gh-signoff-0.2.1 \
  /nix/store/sadlf6dqjpi21mjc8ka40dh7kbyh7d2v-gh-2.86.0 \
  /nix/store/9x735gh1na6bvdilgir7n6c01lwqavyj-gitfetch-1.3.2 \
  /nix/store/2bkglwk9cz0x5jj2vy292fpxydnkimfb-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-482409-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/173yibxfjlq3nmrk02dlvr2bkf908pab-gh-2.86.0 \
  /nix/store/ar5f46pjyz8vq0m69hgy90dhppcbvbaj-gh-contribs-0.10.1 \
  /nix/store/lx4f38xr4hhigc0mivaq7la9g8lnbbpc-gh-f-1.9.0 \
  /nix/store/wraiilm61mf6i39n7r1ylpbk9lwggylw-gh-notify-0-unstable-2024-08-01 \
  /nix/store/x8m7hiq60w3bkjz1k250s6ckgyc08psz-gh-signoff-0.2.1 \
  /nix/store/nba694ww643mc274i06apcwff5s2bcsx-gitfetch-1.3.2 \
  /nix/store/4f78db0y1fkjrv0n3dvkxj9d1amahxqq-gitfetch-1.3.2-dist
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
