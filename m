From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aioaudiobookshelf: 0.1.25 -> 0.2.2
Date: Mon, 23 Nov 2026 18:26:22 +0000
Message-ID: <576280.c7110165265@nixpkgs.nixlore.dev>
In-Reply-To: <576280@nixpkgs.nixlore.dev>
References: <576280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576280#issuecomment-7110165265
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 576280`
Commit: [`6e6306e0e46be588464e7d4a9b41d908f05f435e`](https://github.com/NixOS/nixpkgs/commit/6e6306e0e46be588464e7d4a9b41d908f05f435e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e6306e0e46be588464e7d4a9b41d908f05f435e..pull/576280/head))
Merge: [`15264601948c3ebce2eb1b1f2a415a2f1e3554ca`](https://github.com/NixOS/nixpkgs/commit/15264601948c3ebce2eb1b1f2a415a2f1e3554ca)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/45237632921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/17z6s2d2qlnc0dm8hija91abgw3xakc4-python3.14-aioaudiobookshelf-0.2.2 \
  /nix/store/fpyb0nf3djwb8wax9gybx97q3q45bnlr-python3.13-aioaudiobookshelf-0.2.2 \
  /nix/store/kh2c2d4c18yb6sbjgn2ap67dl1ablmyg-python3.14-aioaudiobookshelf-0.2.2-dist \
  /nix/store/0jxw1pbf4z2pb5wvg711pny18bld76jk-python3.13-aioaudiobookshelf-0.2.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/drv9fnh650iylljg2sbxrdjsx52qzgvk-python3.13-aioaudiobookshelf-0.2.2 \
  /nix/store/biv3hxbjjnn6c3pa2pxwnxzazbj08n5k-python3.13-aioaudiobookshelf-0.2.2-dist \
  /nix/store/0d0clyzx4416wllha70vjxrw2rkxp92v-python3.14-aioaudiobookshelf-0.2.2 \
  /nix/store/b5n6d2fd15c3cdahdjn4b6pmy7pnxnx4-python3.14-aioaudiobookshelf-0.2.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 2 packages built:

- python314Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf

---
### `aarch64-linux`

  :x: 1 package failed to build:

- music-assistant

  :white_check_mark: 2 packages built:

- python314Packages.aioaudiobookshelf
- python313Packages.aioaudiobookshelf
