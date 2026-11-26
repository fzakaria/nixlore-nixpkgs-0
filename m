From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioautomower: 3.1.0 -> 3.2.0
Date: Thu, 26 Nov 2026 04:10:25 +0000
Message-ID: <592794.c7182359610@nixpkgs.nixlore.dev>
In-Reply-To: <592794@nixpkgs.nixlore.dev>
References: <592794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592794#issuecomment-7182359610
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 592794`
Commit: [`5ecc11b41311437aacbf18905471f68cf8dfbec3`](https://github.com/NixOS/nixpkgs/commit/5ecc11b41311437aacbf18905471f68cf8dfbec3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ecc11b41311437aacbf18905471f68cf8dfbec3..pull/592794/head))
Merge: [`9cfee8a4203d8c2ff8bfd2e347ec04e889153df4`](https://github.com/NixOS/nixpkgs/commit/9cfee8a4203d8c2ff8bfd2e347ec04e889153df4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45752378689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5n7bcrpnn8dn5cfqlnxsshxk7zgqhkl-python3.14-aioautomower-3.2.0-dist \
  /nix/store/y2lgl6xbz4cfzxc53ksz5pni6rxj1dn8-python3.13-aioautomower-3.2.0-dist \
  /nix/store/ll5dz6zrf2hi0ccfzr06bcy59xgikpv5-python3.14-aioautomower-3.2.0 \
  /nix/store/8cx65zi9dlghy7a10g82gjzdm1k293w6-python3.13-aioautomower-3.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xvn5938lf94fff6a87yh837bdpn9zl7g-python3.13-aioautomower-3.2.0 \
  /nix/store/xqmmc7gmvp03pfgj6gvxwdbw193rsxnh-python3.14-aioautomower-3.2.0-dist \
  /nix/store/89mjxfjizgkn38v9y5mbrl9xwknlvd57-python3.14-aioautomower-3.2.0 \
  /nix/store/a0zhw72v24v761iv4wcqmj1fk29kgh2s-python3.13-aioautomower-3.2.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.husqvarna_automower

  :white_check_mark: 2 packages built:

- python314Packages.aioautomower
- python313Packages.aioautomower

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.husqvarna_automower

  :white_check_mark: 2 packages built:

- python314Packages.aioautomower
- python313Packages.aioautomower

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.aioautomower
- python314Packages.aioautomower
