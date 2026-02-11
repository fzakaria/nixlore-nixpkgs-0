From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.hdfury: 1.4.2 -> 1.5.0
Date: Wed, 11 Feb 2026 20:39:55 +0000
Message-ID: <489454.c3887060361@nixpkgs.nixlore.dev>
In-Reply-To: <489454@nixpkgs.nixlore.dev>
References: <489454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489454#issuecomment-3887060361
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489454`
Commit: [`e509354f702cf1e47eaad10264bb7e42711bcb1b`](https://github.com/NixOS/nixpkgs/commit/e509354f702cf1e47eaad10264bb7e42711bcb1b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e509354f702cf1e47eaad10264bb7e42711bcb1b..pull/489454/head))
Merge: [`2cd11bc44329b7da05f4a05e0050c499cca52de8`](https://github.com/NixOS/nixpkgs/commit/2cd11bc44329b7da05f4a05e0050c499cca52de8)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922053537

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489454-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1r5v1c6phl1l5b6gs6gc8rrdwbbagf3v-python3.13-hdfury-1.5.0 \
  /nix/store/1hwxzhs0bb656gzajkzx57ahx034hjms-python3.13-hdfury-1.5.0-dist \
  /nix/store/crbc8w55cdanvyd5akngl4jddlyifaq6-python3.14-hdfury-1.5.0 \
  /nix/store/39jmqb3xw6gkr2diavjimjn83hnfq1vx-python3.14-hdfury-1.5.0-dist \
  /nix/store/6ny911md3qk28i0pwnrmifr3xj3jcwwa-homeassistant-test-hdfury-2026.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489454-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/brm7n2al7pwj4j08z2fb02hvc2a18x3m-python3.13-hdfury-1.5.0 \
  /nix/store/k39d809s9a4xkyv643l0q0mfry0db412-python3.13-hdfury-1.5.0-dist \
  /nix/store/idmac7a3byvz3fycdlfk0ma73z8gn416-python3.14-hdfury-1.5.0 \
  /nix/store/7q0crczllg6xsykdm2vwrr90cjqkavxw-python3.14-hdfury-1.5.0-dist \
  /nix/store/89q94ji8jg5zyhjjwbb4qrpp8v3sn2q3-homeassistant-test-hdfury-2026.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489454-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k5gi8pby6mccqilwqycdah5l6251yf50-python3.13-hdfury-1.5.0 \
  /nix/store/3cbjpryafqwmwm114gncckanvh5a32bz-python3.13-hdfury-1.5.0-dist \
  /nix/store/f5vsqhn9awwif4vb0ldvx3l1h88jg21y-python3.14-hdfury-1.5.0 \
  /nix/store/vjpdylsndbv8d7khqq3vai60b15axpgw-python3.14-hdfury-1.5.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489454-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dipkfrl0iypcf1vgphbrnvrhb4ki5k5s-python3.13-hdfury-1.5.0 \
  /nix/store/ff2f2dyck5262v9gsqi56k6h54sjlzrq-python3.13-hdfury-1.5.0-dist \
  /nix/store/y2yfmln25vza9ybawxbw6vd0hvnr6vly-python3.14-hdfury-1.5.0 \
  /nix/store/j8ghrvdkcpj20gh1wg5dpsha834ix9mz-python3.14-hdfury-1.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.hdfury
- python313Packages.hdfury.dist
- python314Packages.hdfury
- python314Packages.hdfury.dist
- tests.home-assistant-component-tests.hdfury

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.hdfury
- python313Packages.hdfury.dist
- python314Packages.hdfury
- python314Packages.hdfury.dist
- tests.home-assistant-component-tests.hdfury

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hdfury
- python313Packages.hdfury.dist
- python314Packages.hdfury
- python314Packages.hdfury.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.hdfury
- python313Packages.hdfury.dist
- python314Packages.hdfury
- python314Packages.hdfury.dist
