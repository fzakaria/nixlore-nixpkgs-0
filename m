From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.imagecodecs: 2026.10.10 -> 2026.11.11
Date: Fri, 04 Dec 2026 03:05:11 +0000
Message-ID: <594811.c7399675403@nixpkgs.nixlore.dev>
In-Reply-To: <594811@nixpkgs.nixlore.dev>
References: <594811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594811#issuecomment-7399675403
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594811`
Commit: `9ffd68ccef9460fce6f3ade12e7f1e982055c492`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python313Packages.ngff-zarr
- python313Packages.multiscale-spatial-image
- python314Packages.ngff-zarr
- python314Packages.multiscale-spatial-image

  ✅ 17 packages built:

- python313Packages.imagecodecs
- python313Packages.datalab-platform
- python313Packages.sigima
- python313Packages.sigimax
- python313Packages.swcgeom
- datalab
- python314Packages.imagecodecs
- python314Packages.datalab-platform
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python314Packages.sigima
- python314Packages.swcgeom
- python314Packages.sigimax
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac

---
### `aarch64-darwin`

  ❌ 5 packages failed to build:

- python313Packages.sigimax
- python313Packages.datalab-platform
- datalab
- python314Packages.datalab-platform
- python314Packages.sigimax

  ✅ 12 packages built:

- python313Packages.imagecodecs
- python313Packages.sigima
- python313Packages.swcgeom
- python314Packages.imagecodecs
- python314Packages.sigima
- python314Packages.swcgeom
- python313Packages.odc-geo
- python313Packages.odc-loader
- python313Packages.odc-stac
- python314Packages.odc-geo
- python314Packages.odc-loader
- python314Packages.odc-stac

----

All the failed package was broken before this PR:

### x86_64-linux

- (Dependency failed)  python3.13-ngff-zarr-0.43.0  2026-12-03  https://hydra.nixos.org/build/355964144
- (Dependency failed)  python3.13-multiscale-spatial-image-2.1.0  2026-12-03  https://hydra.nixos.org/build/355964133
- (Dependency failed)  python3.14-ngff-zarr-0.43.0  2026-12-03  https://hydra.nixos.org/build/355964626
- (Dependency failed)  python3.14-multiscale-spatial-image-2.1.0  2026-12-03  https://hydra.nixos.org/build/355964619

### aarch64-darwin

- (Dependency failed)  python3.13-sigimax-1.1.1  2026-11-28  https://hydra.nixos.org/build/354609595
- (Dependency failed)  python3.13-datalab-platform-1.4.1  2026-11-28  https://hydra.nixos.org/build/354588676
- (Dependency failed)  datalab-platform-1.4.1  2026-11-28  https://hydra.nixos.org/build/354482566
- (Dependency failed)  python3.14-datalab-platform-1.4.1  2026-11-28  https://hydra.nixos.org/build/354622607
- (Dependency failed)  python3.14-sigimax-1.1.1  2026-11-28  https://hydra.nixos.org/build/354643434
