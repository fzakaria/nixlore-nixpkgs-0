From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v2ray-geoip: enable structuredAttrs and strictDeps
Date: Mon, 30 Nov 2026 02:29:00 +0000
Message-ID: <595287.c7267045138@nixpkgs.nixlore.dev>
In-Reply-To: <595287@nixpkgs.nixlore.dev>
References: <595287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595287#issuecomment-7267045138
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 595287`
Commit: [`eeb2672cfd45224f110ed6938a38d9519652f433`](https://github.com/NixOS/nixpkgs/commit/eeb2672cfd45224f110ed6938a38d9519652f433) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eeb2672cfd45224f110ed6938a38d9519652f433..pull/595287/head))
Merge: [`90044bb2db296d06fc952ac41c9b617cd4046118`](https://github.com/NixOS/nixpkgs/commit/90044bb2db296d06fc952ac41c9b617cd4046118)

Logs: https://github.com/ethancedwards8/nixpkgs-review-gha/actions/runs/46340088275/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/lhij046qkybd1cya73hcwjsbi6gmvdsq-stelliberty-2.0.36 \
  /nix/store/rvn4djzxavvin9k55ih8vssqk5jgv117-v2ray-core-5.49.0 \
  /nix/store/3azyn20r0hhnfwsq0678v0ydypcnl2bp-v2raya-2.2.7.5 \
  /nix/store/4k50xx6q48pgp36yrcg8k14zwbpzb6a2-ivpn-service-3.16.1 \
  /nix/store/4blm7s33y2n634i3cf9xlf0iydslqj78-ivpn-ui-3.16.1 \
  /nix/store/az3mnzr383m9yqqgvzqxidyk9mbklq7g-sparkle-1.26.10 \
  /nix/store/sh7zz26afs6ylqqjm8m1cv00wchbv8w2-clash-verge-rev-2.5.2 \
  /nix/store/h73lcywz1s553ggdj2ff4hylg4dp3mdf-v2ray-geoip-2026-11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/jmrsp0k4sg7qyc3l9b9hlwaagi7ly7fk-v2raya-2.2.7.5 \
  /nix/store/c4kgnz0322sjpbhyxdp7cj3mxf20nydd-clash-verge-rev-2.5.2 \
  /nix/store/w5fpf9krxppq5i2jb17c3zxqpnf2abii-v2ray-geoip-2026-11 \
  /nix/store/3hlv54lz3c4pxrhyahghsx0qj9jd3hg8-v2ray-core-5.49.0 \
  /nix/store/zr60c0b4ij88m95i4zc5p4mls95cvrsb-sparkle-1.26.10 \
  /nix/store/cd1i69fb9ajy5yj5hi2ns1810najmb6z-stelliberty-2.0.36 \
  /nix/store/6w08mjw57s5jnxk2b2p98mj92s4fiavl-ivpn-service-3.16.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://ethancedwards8.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    ethancedwards8.cachix.org-1:YMasjqyFnDreRQ9GXmnPIshT3tYyFHE2lUiNhbyIxOc=
  ' \
  /nix/store/9a0gmi1bnxaxm2g43pf22vyxfgncsmxz-v2ray-geoip-2026-11 \
  /nix/store/zsf26d1h0gh5yrii7pzz4ja47mm00sj6-v2ray-core-5.49.0 \
  /nix/store/x2d97rs4cy3rm6zjhkqqwjmr7dxn4304-sparkle-1.26.10
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- ivpn-service
- clash-verge-rev
- ivpn-ui
- v2ray
- v2ray-geoip
- v2raya
- sparkle
- stelliberty

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- ivpn-service
- stelliberty
- v2ray
- v2ray-geoip
- v2raya
- sparkle
- clash-verge-rev

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- sparkle
- v2ray
- v2ray-geoip
