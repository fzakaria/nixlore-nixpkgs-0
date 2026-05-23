From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.obspec: skip pytest-mypy-plugins test under sandbox
Date: Sat, 23 May 2026 14:07:01 +0000
Message-ID: <523365.c4525590692@nixpkgs.nixlore.dev>
In-Reply-To: <523365@nixpkgs.nixlore.dev>
References: <523365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523365#issuecomment-4525590692
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523365`
Commit: [`811ba3b6b105d1969f01dd0bf62b579d1609be4e`](https://github.com/NixOS/nixpkgs/commit/811ba3b6b105d1969f01dd0bf62b579d1609be4e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/811ba3b6b105d1969f01dd0bf62b579d1609be4e..pull/523365/head))
Merge: [`aaa2bfb3308a7ed41b3ad2bb5e9da497af7cd21a`](https://github.com/NixOS/nixpkgs/commit/aaa2bfb3308a7ed41b3ad2bb5e9da497af7cd21a)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26334460307

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.obspec
- python313Packages.obspec.dist
- python314Packages.obspec
- python314Packages.obspec.dist

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.obspec
- python313Packages.obspec.dist
- python314Packages.obspec
- python314Packages.obspec.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.obspec
- python313Packages.obspec.dist
- python314Packages.obspec
- python314Packages.obspec.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.async-geotiff
- python313Packages.async-geotiff.dist
- python313Packages.async-tiff
- python313Packages.async-tiff.dist
- python313Packages.rio-tiler
- python313Packages.rio-tiler.dist
- python314Packages.async-geotiff
- python314Packages.async-geotiff.dist
- python314Packages.async-tiff
- python314Packages.async-tiff.dist
- python314Packages.rio-tiler
- python314Packages.rio-tiler.dist

  :white_check_mark: 4 packages built:

- python313Packages.obspec
- python313Packages.obspec.dist
- python314Packages.obspec
- python314Packages.obspec.dist
