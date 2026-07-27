From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sfcgal,python3Packages.pysfcgal:_2.2.0_?= =?utf-8?q?=E2=86=92_2.3.0?=
Date: Mon, 27 Jul 2026 08:04:52 +0000
Message-ID: <533665.c5088822792@nixpkgs.nixlore.dev>
In-Reply-To: <533665@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665#issuecomment-5088822792
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#533665](https://github.com/NixOS/nixpkgs/pull/533665)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533665`
Commit: [`aa08baeeb25014855b052977d3490df89a1efe7e`](https://github.com/NixOS/nixpkgs/commit/aa08baeeb25014855b052977d3490df89a1efe7e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/aa08baeeb25014855b052977d3490df89a1efe7e..pull/533665/head))
Merge: [`428b644febb787e8180cc34eca32bccfa65fa351`](https://github.com/NixOS/nixpkgs/commit/428b644febb787e8180cc34eca32bccfa65fa351)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/30246661513

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist
- sfcgal

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist
- sfcgal

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pysfcgal
- python313Packages.pysfcgal.dist
- python314Packages.pysfcgal
- python314Packages.pysfcgal.dist

  :white_check_mark: 1 package built:

- sfcgal

---

Error logs: `aarch64-darwin`

python313Packages.pysfcgal
<pre>tests/test_extrusion.py:298: AssertionError
=============================== warnings summary ===============================
tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-15753-4072630177/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
=========== 2 failed, 644 passed, 1 deselected, 1 warning in 16.11s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>

python314Packages.pysfcgal
<pre>tests/test_extrusion.py:298: AssertionError
=============================== warnings summary ===============================
tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-15753-4072630178/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
=========== 2 failed, 644 passed, 1 deselected, 1 warning in 16.10s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>
