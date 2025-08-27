From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.14.1 -> 0.15.1
Date: Wed, 27 Aug 2025 16:35:43 +0000
Message-ID: <435835.c3228935566@nixpkgs.nixlore.dev>
In-Reply-To: <435835@nixpkgs.nixlore.dev>
References: <435835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435835#issuecomment-3228935566
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 435835`
Commit: [`db48921d1a5ddf571543cfc3228b2da9979228e2`](https://github.com/NixOS/nixpkgs/commit/db48921d1a5ddf571543cfc3228b2da9979228e2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/db48921d1a5ddf571543cfc3228b2da9979228e2..pull/435835/head))
Merge: [`72a324b63b97de37eacd1f041811896c1cf10457`](https://github.com/NixOS/nixpkgs/commit/72a324b63b97de37eacd1f041811896c1cf10457)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/17270925663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435835-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/dlpqgvvy0c65fjcapcg5hi95s1ds9hjv-cargo-zigbuild-0.20.1 \
  /nix/store/899xkhi4dqrnwkjygblfkjs0glr9vwbv-ncdu-2.9.1 \
  /nix/store/zj28dr5ggwl1qx50l0m8y6dmc1p3ipdr-ocaml5.2.1-owi-0.2-unstable-2025-08-18 \
  /nix/store/bgvh8y2ppvx39dk7q2bx5amcbw5v0zf9-river-ultitile-1.3.0 \
  /nix/store/ljbfmf4kijq52f55pr36rvr25lsvrhnb-stdenv-linux
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-435835-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y3vlwgh051csjjqyb6cmin67bqh38d7d-cargo-zigbuild-0.20.1 \
  /nix/store/fwxsk9wd1y35j9y00n4rmirs2836nyjx-ncdu-2.9.1 \
  /nix/store/3kmwgd6xjr94b4ha1jzlzmyj4khg4pwj-ocaml5.2.1-owi-0.2-unstable-2025-08-18 \
  /nix/store/i7v4np35r6dr0mdq3g9d36fd3948kc4a-river-ultitile-1.3.0 \
  /nix/store/0cy1a175rrnpmh6fp0c6c3qhix92q7rs-stdenv-linux
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-435835-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/pyrszwipqax2cqhgmykwqjgbdcjnm3l1-cargo-zigbuild-0.20.1 \
  /nix/store/9j74hlcjbwg1zn919cdrph9slgjd4pm9-ncdu-2.9.1 \
  /nix/store/hdd6rl8krfn68br2f9p8rrwilp18xvgx-stdenv-darwin
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- cargo-zigbuild
- ncdu
- owi
- river-ultitile
- zigStdenv

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- cargo-zigbuild
- ncdu
- owi
- river-ultitile
- zigStdenv

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- cargo-zigbuild
- ncdu
- zigStdenv

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- cargo-zigbuild
- ncdu
- zigStdenv
