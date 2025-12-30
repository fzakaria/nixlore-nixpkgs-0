From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.morecantile: fix build
Date: Tue, 30 Dec 2025 08:11:48 +0000
Message-ID: <475130.c3698614044@nixpkgs.nixlore.dev>
In-Reply-To: <475130@nixpkgs.nixlore.dev>
References: <475130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475130#issuecomment-3698614044
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475130`
Commit: [`84c3bf4a779a0e1e7d92d2901620fba6dfba3cca`](https://github.com/NixOS/nixpkgs/commit/84c3bf4a779a0e1e7d92d2901620fba6dfba3cca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/84c3bf4a779a0e1e7d92d2901620fba6dfba3cca..pull/475130/head))
Merge: [`7b73ea91c10eb7fbd7a7084dc2636c851fc60fc1`](https://github.com/NixOS/nixpkgs/commit/7b73ea91c10eb7fbd7a7084dc2636c851fc60fc1)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/20591893479

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.morecantile
- python312Packages.morecantile.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.morecantile
- python312Packages.morecantile.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.morecantile
- python312Packages.morecantile.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist

---

Error logs: `x86_64-darwin`

python312Packages.morecantile
<pre>tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888306/source/morecantile/models.py:948: PointOutsideTMSBounds: Point (20037508.342789244, -20037508.342789244) is outside TMS bounds [-20037508.342789244, 20037508.342789244, 20037508.342789244, -20037508.342789244].
    warnings.warn(

tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888306/source/morecantile/models.py:1093: PointOutsideTMSBounds: Point (-180, -85) is outside TMS bounds.
    warnings.warn(

tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888306/source/morecantile/models.py:1093: PointOutsideTMSBounds: Point (-180, 85) is outside TMS bounds.
    warnings.warn(

tests/test_morecantile.py::test_is_valid_overzoom
  /nix/build/nix-19019-2747888306/source/morecantile/models.py:842: UserWarning: TileMatrix not found for level: 25 - Creating values from TMS Scale.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_morecantile.py::test_tiles_when_tms_bounds_and_provided_bounds_cross_antimeridian[bounds0-6-32750-tms_bbox0] - assert BoundingBox(l...6368, top=0.0) == (100.23646734...50376368, 0.0)
============ 1 failed, 272 passed, 3 xfailed, 5 warnings in 54.69s =============</pre>

python313Packages.morecantile
<pre>tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888305/source/morecantile/models.py:948: PointOutsideTMSBounds: Point (20037508.342789244, -20037508.342789244) is outside TMS bounds [-20037508.342789244, 20037508.342789244, 20037508.342789244, -20037508.342789244].
    warnings.warn(

tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888305/source/morecantile/models.py:1093: PointOutsideTMSBounds: Point (-180, -85) is outside TMS bounds.
    warnings.warn(

tests/test_models.py::test_bottomleft_origin
  /nix/build/nix-19019-2747888305/source/morecantile/models.py:1093: PointOutsideTMSBounds: Point (-180, 85) is outside TMS bounds.
    warnings.warn(

tests/test_morecantile.py::test_is_valid_overzoom
  /nix/build/nix-19019-2747888305/source/morecantile/models.py:842: UserWarning: TileMatrix not found for level: 25 - Creating values from TMS Scale.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_morecantile.py::test_tiles_when_tms_bounds_and_provided_bounds_cross_antimeridian[bounds0-6-32750-tms_bbox0] - assert BoundingBox(l...6368, top=0.0) == (100.23646734...50376368, 0.0)
============ 1 failed, 272 passed, 3 xfailed, 5 warnings in 54.68s =============</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python312Packages.morecantile
- python312Packages.morecantile.dist
- python313Packages.morecantile
- python313Packages.morecantile.dist
