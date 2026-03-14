From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.87.3 -> 2.88.1
Date: Sat, 14 Mar 2026 18:00:47 +0000
Message-ID: <499873.c4060994002@nixpkgs.nixlore.dev>
In-Reply-To: <499873@nixpkgs.nixlore.dev>
References: <499873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499873#issuecomment-4060994002
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499873`
Commit: [`ccd7c69f9670f35704dbc86de3970efdd1e6c9c8`](https://github.com/NixOS/nixpkgs/commit/ccd7c69f9670f35704dbc86de3970efdd1e6c9c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ccd7c69f9670f35704dbc86de3970efdd1e6c9c8..pull/499873/head))
Merge: [`5190d7067aaa902a47dd379782faf2b2dee50c50`](https://github.com/NixOS/nixpkgs/commit/5190d7067aaa902a47dd379782faf2b2dee50c50)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23093199001

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499873-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dc27fz78j2awngl7nqnac06nl325l41b-gh-contribs-0.10.1 \
  /nix/store/cs4psr0lx1g2ydyab281dmkiazrlp91q-gh-f-1.9.0 \
  /nix/store/ym0pc23c16a5zw4zxl5nlvls87f7fq07-gh-notify-0-unstable-2024-08-01 \
  /nix/store/d14wlgkgzmjfdgc8f073lv0svnhvf0yc-gh-signoff-0.2.1 \
  /nix/store/5kfwybhz7v7ibsg34m6ym2hw5v9ah0nz-gh-2.88.1 \
  /nix/store/2j74axp307psbm33zxrnhhyf49rlhq14-gitfetch-1.3.2 \
  /nix/store/nq96fv4dnq1a6s8igqqzm3vr3ak4yfnn-gitfetch-1.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-499873-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/9gq11agg9pw4na2rfs8r8vfn16kn8wcd-gh-2.88.1 \
  /nix/store/n69hyls4pbxyasdzi6k35bp6p6d9h8ns-gh-contribs-0.10.1 \
  /nix/store/lfjbd3y2k6yw81vlp66lb8gij4ihn8bm-gh-f-1.9.0 \
  /nix/store/jl3zw2mzswjbvvl6fpl0zycixxncmhm2-gh-notify-0-unstable-2024-08-01 \
  /nix/store/99zkg42r378zv6yddab39zwabwp8nf24-gh-signoff-0.2.1 \
  /nix/store/6d6ny1a6c6zwhb4qv54m7v1wrr1h6a3c-gitfetch-1.3.2 \
  /nix/store/qvlqi1sjxkfcpkgbw8kd3gyiyzg39wah-gitfetch-1.3.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499873-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hhp9sw7sj96zpq3yipkyad0bs1nkbljf-gh-contribs-0.10.1 \
  /nix/store/m2c8sm2jabc92xy5nzw9iy4p70shjgkk-gh-f-1.9.0 \
  /nix/store/jgi17iclk9ajgy3m5myydlrgpw9dmbi0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/c934kw428q3b6l7b6im124xhqw3adyh2-gh-signoff-0.2.1 \
  /nix/store/3dw0bczibkd975qb0sxs6xn217ja7s8h-gh-2.88.1 \
  /nix/store/zqhf5c8yc52gynijn7f3infk3sx23rpr-gitfetch-1.3.2 \
  /nix/store/n1la8wxka66kwj4lqwv2zb1cx77933zw-gitfetch-1.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-499873-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a1i791nra2ivwww08klq5q97wngql6yn-gh-2.88.1 \
  /nix/store/qz4gklqmkghjv94g84wd7lr9v595jirg-gh-contribs-0.10.1 \
  /nix/store/di81v91knvhlpxsszzqj2i84i0rlqr88-gh-f-1.9.0 \
  /nix/store/fwpbyv2sp9df03jj060dgyrmh5fgxnkd-gh-notify-0-unstable-2024-08-01 \
  /nix/store/3kbj0lqzcl755lpmin79xi88c0nhs33w-gh-signoff-0.2.1 \
  /nix/store/038fd0fv30a1bzqlw2qn1xdw1x82d2r8-gitfetch-1.3.2 \
  /nix/store/skd6gz625sfzndrb9dv097pf46psjali-gitfetch-1.3.2-dist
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
