From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.surepy: 0.9.0 -> 0.10.0
Date: Mon, 19 Oct 2026 18:46:36 +0000
Message-ID: <575565.c6274677142@nixpkgs.nixlore.dev>
In-Reply-To: <575565@nixpkgs.nixlore.dev>
References: <575565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575565#issuecomment-6274677142
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`23aaa5d`](https://github.com/Defelo/nixpkgs-review-gha/commit/23aaa5d5f8aa6035ae4e52d716411b8c938bccbf))

Command: `nixpkgs-review pr 575565`
Commit: [`4da896ae0d873712be3e75c0372772a090bc306f`](https://github.com/NixOS/nixpkgs/commit/4da896ae0d873712be3e75c0372772a090bc306f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4da896ae0d873712be3e75c0372772a090bc306f..pull/575565/head))
Merge: [`92853cc8a68ca90ee159a5e2d236c193582b5a91`](https://github.com/NixOS/nixpkgs/commit/92853cc8a68ca90ee159a5e2d236c193582b5a91)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39304609671/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/47xg67z9mj8hccvgqq4k0v5ww3yhwp2m-python3.14-surepy-0.10.0-dist \
  /nix/store/s3n7symnrzzh820bv2222lzjkvirmq4i-homeassistant-test-surepetcare-2026.10.2 \
  /nix/store/bk8925r9h9zv6zgm3n0pqpakafxhq3r4-python3.14-surepy-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zy5q6y3wjqwlq509kcx58n22m9k41fwq-python3.14-surepy-0.10.0-dist \
  /nix/store/57dpdzspdm6mkb5kaifq2k76s4r2c3x5-python3.14-surepy-0.10.0 \
  /nix/store/n0583mlv8vcjgpk8vjj4266fj7m62cdi-homeassistant-test-surepetcare-2026.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j869976qk3kmrln2b9qaf8s30r3yp3w8-python3.14-surepy-0.10.0 \
  /nix/store/i9agiagcn58bpkhrmdm7gwff82j5ib2x-python3.14-surepy-0.10.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.surepy

  :white_check_mark: 2 packages built:

- python314Packages.surepy
- tests.home-assistant-components.surepetcare

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.surepy

  :white_check_mark: 2 packages built:

- python314Packages.surepy
- tests.home-assistant-components.surepetcare

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python313Packages.surepy

  :white_check_mark: 1 package built:

- python314Packages.surepy
