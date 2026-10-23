From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pykmtronic: 0.3.0 -> 0.4.0
Date: Fri, 23 Oct 2026 04:39:48 +0000
Message-ID: <557677.c6357524351@nixpkgs.nixlore.dev>
In-Reply-To: <557677@nixpkgs.nixlore.dev>
References: <557677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557677#issuecomment-6357524351
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 557677`
Commit: [`a402b72af8e176c83b8222f1867999114da14001`](https://github.com/NixOS/nixpkgs/commit/a402b72af8e176c83b8222f1867999114da14001) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a402b72af8e176c83b8222f1867999114da14001..pull/557677/head))
Merge: [`518bb3f126c617475b666964d30b7392d5885968`](https://github.com/NixOS/nixpkgs/commit/518bb3f126c617475b666964d30b7392d5885968)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39901168139/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wb6ixlamrspb5y6s3z84mdkdl8lpa8sr-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/8pfb2gdfs11m92w19l6db74n6nwagvlz-python3.13-pykmtronic-0.4.0-dist \
  /nix/store/f3rs43m8xkdcp2pzz521jywz4h4igx77-python3.13-pykmtronic-0.4.0 \
  /nix/store/dq1l7qckqxhn2x6spnqhkbx37rsz6ilv-python3.14-pykmtronic-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzjw7777c01l56p4drxp9ych5ihffqhs-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/kx9w10vgrgsv1xx19y3zfk0mlm6s6i4z-python3.14-pykmtronic-0.4.0 \
  /nix/store/d6kz88xg43rr9fq4p90ww516g1qfgr5h-python3.13-pykmtronic-0.4.0 \
  /nix/store/f9hmaaww5rm1ck9fw0scnpxfdqh5qv07-python3.13-pykmtronic-0.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2skccdzxlsrxswg59c6k9sk33swvp54q-python3.14-pykmtronic-0.4.0 \
  /nix/store/hi70bn542gdkxk3r4mj0iymih46w2zrr-python3.13-pykmtronic-0.4.0-dist \
  /nix/store/0xwcf6yygw608car4sxrk4bpiysbw6hc-python3.14-pykmtronic-0.4.0-dist \
  /nix/store/6rli5zhz7c1gd4qbplwdq2fvy3ldj5ai-python3.13-pykmtronic-0.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kmtronic

  :white_check_mark: 2 packages built:

- python313Packages.pykmtronic
- python314Packages.pykmtronic

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.kmtronic

  :white_check_mark: 2 packages built:

- python313Packages.pykmtronic
- python314Packages.pykmtronic

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.pykmtronic
- python314Packages.pykmtronic
