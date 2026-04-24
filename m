From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tftpy: 0.8.6 -> 0.8.7
Date: Fri, 24 Apr 2026 12:59:19 +0000
Message-ID: <509041.c4313377592@nixpkgs.nixlore.dev>
In-Reply-To: <509041@nixpkgs.nixlore.dev>
References: <509041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509041#issuecomment-4313377592
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509041`
Commit: [`d6704e85c2c6d8954b4bc8a898d3305d1d8257f7`](https://github.com/NixOS/nixpkgs/commit/d6704e85c2c6d8954b4bc8a898d3305d1d8257f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d6704e85c2c6d8954b4bc8a898d3305d1d8257f7..pull/509041/head))
Merge: [`3d69e16550357134abc3e37f035f71e0ef25574a`](https://github.com/NixOS/nixpkgs/commit/3d69e16550357134abc3e37f035f71e0ef25574a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24890430775

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509041-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/nikyca92pg6p57j32pggzf6ny9zj93qa-python3.13-tftpy-0.8.7 \
  /nix/store/3hcwvzd090dc0r071rqi2ml1y7wl41fp-python3.13-tftpy-0.8.7-dist \
  /nix/store/fy1xyk9iwpl7j5z53dz152rm5xn61q0j-python3.14-tftpy-0.8.7 \
  /nix/store/hsc5xwj90yahbp5k2q9iwhhz93r6bpdb-python3.14-tftpy-0.8.7-dist \
  /nix/store/cwi0fsawn66pvv43ir8jwscaz4gh4lws-snagboot-2.4 \
  /nix/store/8jq83m6iws8mm4ca7mky8y8l5x6wrafk-snagboot-2.4-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-509041-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1201in1qy2d5qmjg90075dsfq9pg373h-python3.13-tftpy-0.8.7 \
  /nix/store/m6bjpqd0m6zjlx4w9ywzxaizfiy6rsxy-python3.13-tftpy-0.8.7-dist \
  /nix/store/jrypzl6j2bdp6bsl99s5kpjvdxxkcfa6-python3.14-tftpy-0.8.7 \
  /nix/store/l9c0bab7q744w5a5s1cnaq04h3ajzfq6-python3.14-tftpy-0.8.7-dist \
  /nix/store/4jh3p6ckdqnvs9swfk06lxj4c6dyxbl1-snagboot-2.4 \
  /nix/store/b13q1awpk6ri5v38y0k55izzzlngxll7-snagboot-2.4-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509041-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wy3igfjlap7g440sy2rrxmvk1pv8in6q-python3.13-tftpy-0.8.7 \
  /nix/store/i13rxlbnyvdgli128mfadza9zird793r-python3.13-tftpy-0.8.7-dist \
  /nix/store/f05b9b6dvali539adp19c7g7ky7nsd7w-python3.14-tftpy-0.8.7 \
  /nix/store/2svp6yg8jaq6wajjanr76lfqd03xkgkv-python3.14-tftpy-0.8.7-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-509041-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4l0l874179c8g37vskc1kkvs0c8r4nnh-python3.13-tftpy-0.8.7 \
  /nix/store/64ks9jf2dr9z5q1d27hhp82aikdn127c-python3.13-tftpy-0.8.7-dist \
  /nix/store/bhcv9mdgs99xfkgcj28dyj0nrr52n8nr-python3.14-tftpy-0.8.7 \
  /nix/store/ksl30caah7rfi0s879qhf3rhk6i8fcd4-python3.14-tftpy-0.8.7-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.tftpy
- python313Packages.tftpy.dist
- python314Packages.tftpy
- python314Packages.tftpy.dist
- snagboot
- snagboot.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.tftpy
- python313Packages.tftpy.dist
- python314Packages.tftpy
- python314Packages.tftpy.dist
- snagboot
- snagboot.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tftpy
- python313Packages.tftpy.dist
- python314Packages.tftpy
- python314Packages.tftpy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.tftpy
- python313Packages.tftpy.dist
- python314Packages.tftpy
- python314Packages.tftpy.dist
