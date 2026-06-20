From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sfcgal,python3Packages.pysfcgal:_2.2.0_?= =?utf-8?q?=E2=86=92_2.3.0?=
Date: Sat, 20 Jun 2026 18:21:34 +0000
Message-ID: <533665.c4759524431@nixpkgs.nixlore.dev>
In-Reply-To: <533665@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665#issuecomment-4759524431
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 533665`
Commit: [`980774206d5df719d3277b681c79708b50dd207d`](https://github.com/NixOS/nixpkgs/commit/980774206d5df719d3277b681c79708b50dd207d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/980774206d5df719d3277b681c79708b50dd207d..pull/533665/head))
Merge: [`2d9a9c8b98dcae669f09d82920edf1aeb60f1d76`](https://github.com/NixOS/nixpkgs/commit/2d9a9c8b98dcae669f09d82920edf1aeb60f1d76)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/27879274105

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.pysfcgal
- python314Packages.pysfcgal
- sfcgal

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal

  :white_check_mark: 1 package built:

- sfcgal

---

python313Packages.pysfcgal
<pre>
tests/test_boundary.py:34: AssertionError
=============================== warnings summary ===============================
tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /build/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...xfffff417cfc0&gt; == &lt;pysfcgal.geo...xfffff417cd60&gt;
=========== 1 failed, 645 passed, 1 deselected, 1 warning in 14.04s ============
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
<pre>
tests/test_boundary.py:34: AssertionError
=============================== warnings summary ===============================
tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /build/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...xfffff34f36f0&gt; == &lt;pysfcgal.geo...xfffff34f3950&gt;
=========== 1 failed, 645 passed, 1 deselected, 1 warning in 14.04s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal

  :white_check_mark: 1 package built:

- sfcgal

---

python313Packages.pysfcgal
<pre>tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-7578-1241074961/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/primitive/test_primitive.py::test_create_from_base_class[Torus (5)] - assert 2.0 == 6.2
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...t 0x10ad24510&gt; == &lt;pysfcgal.geo...t 0x10b231350&gt;
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
====== 4 failed, 642 passed, 1 deselected, 1 warning in 303.49s (0:05:03) ======
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.Tube radius cannot be greater than main radius.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>

python314Packages.pysfcgal
<pre>tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-7578-1241074962/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/primitive/test_primitive.py::test_create_from_base_class[Torus (5)] - assert 2.0 == 6.2
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...t 0x10bed7bb0&gt; == &lt;pysfcgal.geo...t 0x10bed7ce0&gt;
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
====== 4 failed, 642 passed, 1 deselected, 1 warning in 303.52s (0:05:03) ======
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.Tube radius cannot be greater than main radius.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pysfcgal
- python314Packages.pysfcgal

  :white_check_mark: 1 package built:

- sfcgal

---

python313Packages.pysfcgal
<pre>tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-19976-3093934436/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/primitive/test_primitive.py::test_create_from_base_class[Torus (5)] - assert 2.0 == 6.2
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...t 0x104884510&gt; == &lt;pysfcgal.geo...t 0x104b65350&gt;
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
=========== 4 failed, 642 passed, 1 deselected, 1 warning in 16.36s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.Tube radius cannot be greater than main radius.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>

python314Packages.pysfcgal
<pre>tests/test_rotate.py::test_rotate_around_2d_point[coordinates0-1.5707963267948966-center_coordinates0-expected_coordinates0]
  /nix/build/nix-19976-3093934437/source/tests/test_rotate.py:58: DeprecationWarning: rotate_around_2d_point() is deprecated. Use rotate() instead.
    rotated_point = point.rotate_around_2d_point(angle, *center_coordinates)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/primitive/test_primitive.py::test_create_from_base_class[Torus (5)] - assert 2.0 == 6.2
FAILED tests/solid/test_solid.py::test_solid_split_3d - AssertionError: assert &#x27;SOLID Z ((((... 10.0 2.5))))&#x27; == &#x27;SOLID Z ((((...0 ...
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...t 0x1048cbbb0&gt; == &lt;pysfcgal.geo...t 0x1048cbce0&gt;
FAILED tests/test_extrusion.py::test_extrude_straight_skeleton_with_angles - AssertionError: assert &#x27;POLYHEDRALSU...4.28 10.00)))&#x27; == &#x27;POLYHEDRALSU...4....
=========== 4 failed, 642 passed, 1 deselected, 1 warning in 16.33s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.Tube radius cannot be greater than main radius.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>
