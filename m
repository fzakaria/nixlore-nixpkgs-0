From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-25.11] zita-resampler: update license
Date: Tue, 16 Dec 2025 01:21:40 +0000
Message-ID: <471202.c3658295244@nixpkgs.nixlore.dev>
In-Reply-To: <471202@nixpkgs.nixlore.dev>
References: <471202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471202#issuecomment-3658295244
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471202`
Commit: [`e76f6d2f009212a4c2ed7eb09d7c8a2280b351f5`](https://github.com/NixOS/nixpkgs/commit/e76f6d2f009212a4c2ed7eb09d7c8a2280b351f5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e76f6d2f009212a4c2ed7eb09d7c8a2280b351f5..pull/471202/head))
Merge: [`9bc2cd353d10cc0ae949a9763089db60670a7af9`](https://github.com/NixOS/nixpkgs/commit/9bc2cd353d10cc0ae949a9763089db60670a7af9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20252386228

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471202-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ycv6wg2wm96wrfwvx6xzl4lcdv7hzywv-drumgizmo-0.9.20 \
  /nix/store/8070fb2wqn8fv1fhvb0nynylh4kf5f2l-ebumeter-0.5.1 \
  /nix/store/0faz5m3rjm9sz8qda2zwxdpy618ndalc-guitarix-0.46.0 \
  /nix/store/ri2bdcz16d4cr2wxmz62dmz0ry544vfd-infamousPlugins-0.3.2 \
  /nix/store/13w7rnpr8qgwwvxcbcg8z0l2lrdq1fha-jack-example-tools-4 \
  /nix/store/ndwj4132yd04i60vg9qcxjgfmc95hmpm-kapitonov-plugins-pack-1.2.1 \
  /nix/store/b4i6pjn1jc9lskhljsamf1n6nmimi3gc-VoiceOfFaust-1.1.7 \
  /nix/store/0pfhh6wrrwk8a7paidq703xgs4y62pn3-sonic-pi-4.6.0 \
  /nix/store/z1rj70a9gidw4awk47qb7b1csy12dg00-tamgamp.lv2-unstable-2020-06-14 \
  /nix/store/iwzccc90kvxkqv03cv1xnmb2m4yqm4n5-xtuner-1.0 \
  /nix/store/wrajz1zpzg1lhismlqj3d88wjac36n7z-zita-ajbridge-0.8.4 \
  /nix/store/8blbxi0rccjv47hnzr5fyvjankvkgdwr-zita-at1-0.8.2 \
  /nix/store/k97r3pgwnplx1yqj73yp85wnfw2yw5qy-zita-njbridge-0.4.8 \
  /nix/store/aq3fvj8s5n5bgwy1lmchm80w4ndvswn5-zita-resampler-1.11.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-471202-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/04cs8jkff4vca73r3hbjnz03gzzgbr1d-drumgizmo-0.9.20 \
  /nix/store/lq9118fr2sbf9n654wf16f3p32v7dfwg-ebumeter-0.5.1 \
  /nix/store/q9hxii2yl9955fmmwalx7xrqaplqj25a-guitarix-0.46.0 \
  /nix/store/kc1ilncyrj4i5bczsgwdjlyr61lb4xff-infamousPlugins-0.3.2 \
  /nix/store/bfbqxinnpjvqa3k7j9zq6qngj3249iij-jack-example-tools-4 \
  /nix/store/7m6i90m084nwcm7i8z399mrynjj8xp60-kapitonov-plugins-pack-1.2.1 \
  /nix/store/5dcg0i53xbp4rfn9d19z91cx49pjdvdk-sonic-pi-4.6.0 \
  /nix/store/ij3k63b01byr3dxlxjcfbwsccqqq2naq-tamgamp.lv2-unstable-2020-06-14 \
  /nix/store/993i6a49djjz97i2wnf35ijw0w4gjfjy-xtuner-1.0 \
  /nix/store/drkx066hqfnc22f80y8lh64nk3iafi69-zita-ajbridge-0.8.4 \
  /nix/store/47g5pfywcn81lvs4f3xbv3pkcn8dihjf-zita-at1-0.8.2 \
  /nix/store/r4fwxvniw6q729rvvqn12499pg8hcqm9-zita-njbridge-0.4.8 \
  /nix/store/10hbw7dhkzjmyxhra1lyrbkzkhx5lw5w-zita-resampler-1.11.2
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- drumgizmo
- ebumeter
- guitarix
- infamousPlugins
- jack-example-tools
- kapitonov-plugins-pack
- magnetophonDSP.VoiceOfFaust
- sonic-pi
- tamgamp-lv2
- xtuner
- zita-ajbridge
- zita-at1
- zita-njbridge
- zita-resampler

---
### `aarch64-linux`

  :white_check_mark: 13 packages built:

- drumgizmo
- ebumeter
- guitarix
- infamousPlugins
- jack-example-tools
- kapitonov-plugins-pack
- sonic-pi
- tamgamp-lv2
- xtuner
- zita-ajbridge
- zita-at1
- zita-njbridge
- zita-resampler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
