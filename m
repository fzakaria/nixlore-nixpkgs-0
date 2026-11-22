From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tinytuya: 1.20.0 -> 1.21.2
Date: Sun, 22 Nov 2026 20:01:16 +0000
Message-ID: <591797.c7084875007@nixpkgs.nixlore.dev>
In-Reply-To: <591797@nixpkgs.nixlore.dev>
References: <591797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591797#issuecomment-7084875007
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591797`
Commit: [`1cfb39f14ff52167fc4572dfa81d4e2725b9c7c6`](https://github.com/NixOS/nixpkgs/commit/1cfb39f14ff52167fc4572dfa81d4e2725b9c7c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1cfb39f14ff52167fc4572dfa81d4e2725b9c7c6..pull/591797/head))
Merge: [`8c191819622dcef723f7afae84b6c4b0fecca1e4`](https://github.com/NixOS/nixpkgs/commit/8c191819622dcef723f7afae84b6c4b0fecca1e4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45063394142/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fdrqjmishqs4y8a7s0d5yax86ch6ks0x-python3.14-tinytuya-1.21.1 \
  /nix/store/b2axrwdyzn9lkcbqbrb2l2hnkfb5v511-python3.14-tinytuya-1.21.1-dist \
  /nix/store/kghcg6ay2p1a5v3dsfsc76hdlawcbz1v-python3.13-tinytuya-1.21.1 \
  /nix/store/p2prmpbgk72gk82r2zh8j39azabsmiwb-python3.13-tinytuya-1.21.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjz59gmlydg7iskl69cxb2wbr9x0l979-python3.14-tinytuya-1.21.1-dist \
  /nix/store/2k81rifx1wz9rmsrwsvpa1z472wmkbaf-python3.14-tinytuya-1.21.1 \
  /nix/store/7gvdq6whnwnr8npxwxy4ynmp0c1wy6a9-python3.13-tinytuya-1.21.1 \
  /nix/store/jnvv4nl1wm09967cc3nb204hrndv8pya-python3.13-tinytuya-1.21.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0fnp4ammwcb7sbxxr745ayczdlg6v6ky-python3.14-tinytuya-1.21.1 \
  /nix/store/637q4sh13gdn14j7filadrpnfp89h44b-python3.13-tinytuya-1.21.1 \
  /nix/store/m8bkgqmqf4kibgjpcbksrpy8r7wl4jwp-python3.13-tinytuya-1.21.1-dist \
  /nix/store/7b9r73zw9x8f9b2mp3jgf4ksc24xlzda-python3.14-tinytuya-1.21.1-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.tuya_local

  :white_check_mark: 2 packages built:

- python314Packages.tinytuya
- python313Packages.tinytuya

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.tuya_local

  :white_check_mark: 2 packages built:

- python314Packages.tinytuya
- python313Packages.tinytuya

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.tinytuya
- python314Packages.tinytuya
