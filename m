From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ledger-bitcoin: 0.4.1 -> 0.4.3
Date: Fri, 30 Oct 2026 17:46:22 +0000
Message-ID: <570460.c6529532131@nixpkgs.nixlore.dev>
In-Reply-To: <570460@nixpkgs.nixlore.dev>
References: <570460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570460#issuecomment-6529532131
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 570460`
Commit: [`1e398a4200cbb6bd8a4270f4bd2b536c2631e850`](https://github.com/NixOS/nixpkgs/commit/1e398a4200cbb6bd8a4270f4bd2b536c2631e850) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1e398a4200cbb6bd8a4270f4bd2b536c2631e850..pull/570460/head))
Merge: [`8b9aa3a289d2513e2fabd5261b53827e8f08a533`](https://github.com/NixOS/nixpkgs/commit/8b9aa3a289d2513e2fabd5261b53827e8f08a533)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41098988031/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/272i6268lrcv3z1qv3xl7bnhxxq3mavq-python3.13-ledger-bitcoin-0.4.2-dist \
  /nix/store/z1agdx93li5nx74fmz1bjm0xa1b9gsya-electrum-grs-4.5.4 \
  /nix/store/ssynks1dx61sggwh3z0grb95x3v80k6w-python3.14-ledger-bitcoin-0.4.2 \
  /nix/store/94qy9b9shps8cjn1yd7slka4772x6pf7-blockstream-electrs-0.4.1-unstable-2026-04-20 \
  /nix/store/vbbbqpa6rgm4q8y756h22f3axv2i7mxj-python3.13-ledger-bitcoin-0.4.2 \
  /nix/store/nh0lr3pqsnmg4l8cczrrbia7y5m0bmbh-electrum-4.8.3-dist \
  /nix/store/sya9v2r7qkppz5f6q0zaqwq1caq5p6c7-python3.14-ledger-bitcoin-0.4.2-dist \
  /nix/store/7mkyg9j81kwz79y0sjp3wbmc3wg8j7ri-electrum-4.8.3 \
  /nix/store/ksv7fbf5iyz7qggcm9wmgqqil1cab92d-electrum-grs-4.5.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7icf0z4a1rs2rj0cqzml8p2bz8khlf0x-python3.13-ledger-bitcoin-0.4.2-dist \
  /nix/store/9yf52ljyrdfbri8fj9xs8a8hhlw3qlpl-python3.14-ledger-bitcoin-0.4.2-dist \
  /nix/store/hff9nn1w5hqd5cl35h8zfv68q451rvbs-electrum-4.8.3 \
  /nix/store/31ay409v9dncgxxp753s73dlynfl9v2s-electrum-4.8.3-dist \
  /nix/store/d5hxc8jy5z5vdbxfc42psh81ivqycsl0-electrum-grs-4.5.4 \
  /nix/store/09qk1d7hvclddz5ffdskiclfb1qwv3yc-python3.13-ledger-bitcoin-0.4.2 \
  /nix/store/x7vcyyikz3j026ggf58rpnjp4yh1vw15-python3.14-ledger-bitcoin-0.4.2 \
  /nix/store/xz3pzgvg59s34szhb5d62iw7v0r6j200-electrum-grs-4.5.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dr59g7c46c5jhycqdi70dp8wsypk2fn-python3.14-ledger-bitcoin-0.4.2-dist \
  /nix/store/kz3dwhgwvmkcpb0h4q7cg7c4fff18y55-python3.14-ledger-bitcoin-0.4.2 \
  /nix/store/bnkz5pr8h2q684gr6vi2nf01dxfbjka4-python3.13-ledger-bitcoin-0.4.2 \
  /nix/store/54vm98lfc70akkj31np4x489wpq0mzzh-python3.13-ledger-bitcoin-0.4.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- electrum-grs
- python313Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin
- electrum
- blockstream-electrs

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin
- electrum-grs
- electrum

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- electrum
- electrum-grs

  :white_check_mark: 2 packages built:

- python313Packages.ledger-bitcoin
- python314Packages.ledger-bitcoin
