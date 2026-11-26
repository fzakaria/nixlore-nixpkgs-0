From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bsdiff4: 1.4.2 -> 1.4.4
Date: Thu, 26 Nov 2026 02:22:54 +0000
Message-ID: <593110.c7180751001@nixpkgs.nixlore.dev>
In-Reply-To: <593110@nixpkgs.nixlore.dev>
References: <593110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593110#issuecomment-7180751001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593110`
Commit: [`83f5ebaa66d8f720ff53bb2a68da9bac3d3b8941`](https://github.com/NixOS/nixpkgs/commit/83f5ebaa66d8f720ff53bb2a68da9bac3d3b8941) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/83f5ebaa66d8f720ff53bb2a68da9bac3d3b8941..pull/593110/head))
Merge: [`c69a92d93877670c88eade024804e888ae0c2444`](https://github.com/NixOS/nixpkgs/commit/c69a92d93877670c88eade024804e888ae0c2444)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45741358066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/03am7skhq1p2k3v1ycay3a6va5zwykip-payload_dumper-0-unstable-2022-04-11 \
  /nix/store/pprxm41qzpblmndq87ls0ndkwjk4ic5l-pixelflasher-10.0.0.0 \
  /nix/store/m6kw4i3xk3xvzq5bjjklmxjyskv4360j-python3.13-bsdiff4-1.4.4 \
  /nix/store/qmldmnr81xp3r1bp6c3s54anq0g1cjix-python3.13-bsdiff4-1.4.4-dist \
  /nix/store/brza9cd786kv2y5gn3z3yn5yhs5nbacr-amethyst-mod-manager-2.6.4 \
  /nix/store/nk2m0g999plfv0xdkv2vq22x16v7gma3-python3.14-bsdiff4-1.4.4-dist \
  /nix/store/s2wv7kmqs0ngsyjmjxl2nd52405sgp3g-amethyst-mod-manager-2.6.4 \
  /nix/store/4p977m9yjzmcxb0mzyd8njf6paz0a0p8-python3.14-bsdiff4-1.4.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/abhma2phlq9wg5cssqmcd63p8pixkn01-python3.13-bsdiff4-1.4.4 \
  /nix/store/dc2gpnksz4scfns0c2jfmcz3drayijq3-python3.14-bsdiff4-1.4.4-dist \
  /nix/store/0x8cjrwl1y3f9450x9vsdr4qvwrf0xb2-python3.13-bsdiff4-1.4.4-dist \
  /nix/store/h8h5d9af5r0ckdn99ri745sm9s0ab73d-pixelflasher-10.0.0.0 \
  /nix/store/nj4cnhyxrzbfcmzd4znfccgxcm4xh21k-payload_dumper-0-unstable-2022-04-11 \
  /nix/store/iy6mc1ikj6pqjkf7q5hcxc8zcxnq0a76-python3.14-bsdiff4-1.4.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jajl6909dkkd90whfx9wnzv8mm3f80v-python3.14-bsdiff4-1.4.4 \
  /nix/store/jhazc3cg7br4ljxsv0zla1lsyvfrfqjk-python3.13-bsdiff4-1.4.4-dist \
  /nix/store/fkj6dkz60kz9yqkyi3r4l2z3zy4l9z3a-python3.13-bsdiff4-1.4.4 \
  /nix/store/gxi4bl5pz75bv73kki9lqxzliici3x6w-python3.14-bsdiff4-1.4.4-dist \
  /nix/store/038gsdm1is18dj3psd75h6vj4lmywj72-payload_dumper-0-unstable-2022-04-11
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- payload_dumper
- pixelflasher
- python313Packages.bsdiff4
- python314Packages.bsdiff4
- amethyst-mod-manager-unfree
- amethyst-mod-manager

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.bsdiff4
- python314Packages.bsdiff4
- payload_dumper
- pixelflasher

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- payload_dumper
- python313Packages.bsdiff4
- python314Packages.bsdiff4
