From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.evohome-async: 3.1.0 -> 3.4.0
Date: Fri, 20 Nov 2026 22:14:36 +0000
Message-ID: <590615.c7051905040@nixpkgs.nixlore.dev>
In-Reply-To: <590615@nixpkgs.nixlore.dev>
References: <590615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590615#issuecomment-7051905040
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590615`
Commit: [`e38519972e8f7c61cbab8a920ba8405804351d9e`](https://github.com/NixOS/nixpkgs/commit/e38519972e8f7c61cbab8a920ba8405804351d9e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e38519972e8f7c61cbab8a920ba8405804351d9e..pull/590615/head))
Merge: [`a0664f06300d0591fd8e25eb27f167e9779c05fc`](https://github.com/NixOS/nixpkgs/commit/a0664f06300d0591fd8e25eb27f167e9779c05fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44825610720/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k9qcsjcrxyp9wq11a621v4f5sgxj1ill-python3.13-evohome-async-3.4.0-dist \
  /nix/store/6lpmnb0scnl52j99d60ap98v2dp8nfj4-python3.13-evohome-async-3.4.0 \
  /nix/store/i4a14bhkz51qbin7k6jxc1ym02rplras-python3.14-evohome-async-3.4.0-dist \
  /nix/store/fpaganxcavvjs977mnrdn8cvcsbn6wgi-python3.14-evohome-async-3.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akm53qbhrnpzf9yg02xzm766fmsx88vz-python3.14-evohome-async-3.4.0-dist \
  /nix/store/0l9spc43dwxncmd7riqwn9sijilmym2s-python3.13-evohome-async-3.4.0 \
  /nix/store/h1vbx5kc9a2r4kskg2mlvfyj5dcm8g4m-python3.13-evohome-async-3.4.0-dist \
  /nix/store/wjaiwr7bv9f1pzp74x29dssz0ja2ra3d-python3.14-evohome-async-3.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ba128qpml2v9yf66nbvbpq3d3wbrlmlc-python3.14-evohome-async-3.4.0-dist \
  /nix/store/rs9vhr485ihg16nyvx06z81vbqj62fpx-python3.13-evohome-async-3.4.0-dist \
  /nix/store/ks1i392fhckbd503jnz1iyqlm9iynn8b-python3.14-evohome-async-3.4.0 \
  /nix/store/8cy1xg4lhcr56ycg5d6nir5mz9rx3gwa-python3.13-evohome-async-3.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.evohome

  :white_check_mark: 2 packages built:

- python313Packages.evohome-async
- python314Packages.evohome-async

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.home-assistant-components.evohome

  :white_check_mark: 2 packages built:

- python313Packages.evohome-async
- python314Packages.evohome-async

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.evohome-async
- python314Packages.evohome-async
