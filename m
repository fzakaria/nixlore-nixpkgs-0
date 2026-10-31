From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ripe-atlas-cousteau: 2.0.0 -> 2.3.1
Date: Sat, 31 Oct 2026 15:18:00 +0000
Message-ID: <462031.c6545282226@nixpkgs.nixlore.dev>
In-Reply-To: <462031@nixpkgs.nixlore.dev>
References: <462031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462031#issuecomment-6545282226
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 462031 --eval local`
Commit: [`ad4ff8f2a3b7f1d31b1399c39b6355f8ce65964f`](https://github.com/NixOS/nixpkgs/commit/ad4ff8f2a3b7f1d31b1399c39b6355f8ce65964f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad4ff8f2a3b7f1d31b1399c39b6355f8ce65964f..pull/462031/head))
Merge: [`8b0b2dd320b6fa2c5d0eee31ea483c6c3cb37beb`](https://github.com/NixOS/nixpkgs/commit/8b0b2dd320b6fa2c5d0eee31ea483c6c3cb37beb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41212284020/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2wyjz5pkp3n8gh545igb4l90mq6k0bw0-python3.13-ripe-atlas-cousteau-2.3.0 \
  /nix/store/ml33waq9lpxpkbihi6ns34ycrmmppc4s-python3.14-ripe-atlas-cousteau-2.3.0-dist \
  /nix/store/0fpg74jwkz2k8xb64275n9hjppdpz106-python3.14-ripe-atlas-cousteau-2.3.0 \
  /nix/store/avw4mf199kdcq7nc8yg5ghk39k6ikarz-python3.13-ripe-atlas-cousteau-2.3.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r36fmhfrlvp0g8dhmmxc82wi8l07k4b4-python3.13-ripe-atlas-cousteau-2.3.0 \
  /nix/store/i0m08wi5d0npd0gaz16yalbd1b81gwln-python3.14-ripe-atlas-cousteau-2.3.0-dist \
  /nix/store/kdkb8xdhr5nw74lfwhbpjm8mrl47h4l5-python3.13-ripe-atlas-cousteau-2.3.0-dist \
  /nix/store/341sijiz41akg14naz3q5cl79dwyzkdr-python3.14-ripe-atlas-cousteau-2.3.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nlcig0xbhnc038rd8c5bhzkbigp86nms-python3.13-ripe-atlas-cousteau-2.3.0 \
  /nix/store/hxxy6cs1wxs5qabad4z0yqghg99vaqrw-python3.13-ripe-atlas-cousteau-2.3.0-dist \
  /nix/store/4b8ls5cmwshy39pxkfp35h73arljcz9b-python3.14-ripe-atlas-cousteau-2.3.0-dist \
  /nix/store/1d0961hv2jwzpws8xzb7prv2g4mb2ns0-python3.14-ripe-atlas-cousteau-2.3.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- ripe-atlas-tools

  :white_check_mark: 2 packages built:

- python313Packages.ripe-atlas-cousteau
- python314Packages.ripe-atlas-cousteau

---
### `aarch64-linux`

  :x: 1 package failed to build:

- ripe-atlas-tools

  :white_check_mark: 2 packages built:

- python314Packages.ripe-atlas-cousteau
- python313Packages.ripe-atlas-cousteau

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- ripe-atlas-tools

  :white_check_mark: 2 packages built:

- python313Packages.ripe-atlas-cousteau
- python314Packages.ripe-atlas-cousteau
