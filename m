From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gh: 2.89.0 -> 2.90.0
Date: Thu, 16 Apr 2026 21:40:44 +0000
Message-ID: <510703.c4263586946@nixpkgs.nixlore.dev>
In-Reply-To: <510703@nixpkgs.nixlore.dev>
References: <510703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510703#issuecomment-4263586946
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510703`
Commit: [`35174fd4edf93c9ddfa9467fadb7bfcd023f535f`](https://github.com/NixOS/nixpkgs/commit/35174fd4edf93c9ddfa9467fadb7bfcd023f535f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/35174fd4edf93c9ddfa9467fadb7bfcd023f535f..pull/510703/head))
Merge: [`507b2875b6a15d234a7f7207c9bc78e5cc49547c`](https://github.com/NixOS/nixpkgs/commit/507b2875b6a15d234a7f7207c9bc78e5cc49547c)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24535086253

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510703-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b393fqiqqgff1wp92qsbccffqjwmhc4z-gh-contribs-0.10.1 \
  /nix/store/vhwlvwm5j2ans4amshhxl4708ldc85wa-gh-f-1.9.0 \
  /nix/store/f407ja4c1w985y74pqd5vq9m224l6r2p-gh-notify-0-unstable-2024-08-01 \
  /nix/store/k7i6m26acsww0j780p5qf0xinks8g70l-gh-signoff-0.2.1 \
  /nix/store/bq93808fvzim5kjhfqwi0zflqq5zb8ix-gh-2.90.0 \
  /nix/store/fvx3yfhxsl6jwjslya7x32b9gnym7w1g-gitfetch-1.3.3 \
  /nix/store/cwbzcp1ccpkgdx0nkhgxm5yy26schhz3-gitfetch-1.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510703-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bvqkqaab5w78iv2y0xbc1i1wknrzx91h-gh-2.90.0 \
  /nix/store/2dj4qq095fbvqxhgfn6cwamyhv66168v-gh-contribs-0.10.1 \
  /nix/store/kv0whl5caa9bbgxngsf4mypx2krnl8hv-gh-f-1.9.0 \
  /nix/store/q377lmp25l47y8axlgijxdag3d434pqj-gh-notify-0-unstable-2024-08-01 \
  /nix/store/6zw8vi7gqj2bblaacg5dwqq323v91kw7-gh-signoff-0.2.1 \
  /nix/store/k84iii551di9qicz1hkgp8h4y8fnk1fq-gitfetch-1.3.3 \
  /nix/store/iw4mdm0866d7i9vaaskg8jjwj0qh8di7-gitfetch-1.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510703-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x4mvbihhkx5w8mvv63zsnyxh1x0dvx3g-gh-contribs-0.10.1 \
  /nix/store/2z16j4z1kk0kln42505296avp7in0jhd-gh-f-1.9.0 \
  /nix/store/ry9xva9i0hk386f2ra0b9k8s47w13w4w-gh-notify-0-unstable-2024-08-01 \
  /nix/store/jpzc0xh2nzh0lf3ngmynmmy1snsd8bwm-gh-signoff-0.2.1 \
  /nix/store/15fqch02x1qirfc020ld2xbqhlh5ilal-gh-2.90.0 \
  /nix/store/mak2q0ma067aslvfsl33yzafj891hxp5-gitfetch-1.3.3 \
  /nix/store/wld00qskz045dslz7hx48h7ml2l4plyn-gitfetch-1.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510703-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/43jrlgq2a9dgcb5dilpn8zlfb916xn9g-gh-2.90.0 \
  /nix/store/wjzn7d8g2x6bp6vh1gqsy3g13zr58pjb-gh-contribs-0.10.1 \
  /nix/store/k7y0fc11cnis2fkbk5q8z9hblx0as3px-gh-f-1.9.0 \
  /nix/store/wjsgrwcvl3savkb8qi0d93yjmndhmfy0-gh-notify-0-unstable-2024-08-01 \
  /nix/store/h0qagvs18wfvrk59rpqripd9ndas5xi1-gh-signoff-0.2.1 \
  /nix/store/p5d0y6w56n4ld9rm6iiqs3xziy5d9han-gitfetch-1.3.3 \
  /nix/store/q0hfjlq56ricgbj892hpsayjkhfgfhyq-gitfetch-1.3.3-dist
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
