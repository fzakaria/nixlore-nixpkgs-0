From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_sfcgal,python3Packages.pysfcgal:_2.2.0_?= =?utf-8?q?=E2=86=92_2.3.0?=
Date: Sun, 21 Jun 2026 12:24:46 +0000
Message-ID: <533665.c4761953564@nixpkgs.nixlore.dev>
In-Reply-To: <533665@nixpkgs.nixlore.dev>
References: <533665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533665#issuecomment-4761953564
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533665`
Commit: `980774206d5df719d3277b681c79708b50dd207d`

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
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...xfffff4154fc0&gt; == &lt;pysfcgal.geo...xfffff4154d60&gt;
=========== 1 failed, 645 passed, 1 deselected, 1 warning in 18.99s ============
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
FAILED tests/test_boundary.py::test_boundary[MultiLineString] - assert &lt;pysfcgal.geo...xfffff36276f0&gt; == &lt;pysfcgal.geo...xfffff3627950&gt;
=========== 1 failed, 645 passed, 1 deselected, 1 warning in 19.28s ============
During centroid(A):  with A: LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTILINESTRING Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: MULTIPOLYGON Z (((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYGON Z ((0/1 0/1 0/1,10/1 10/1 0/1,10/1 10/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.function is not fully implemented (orientation, covering and intersections of interior shells missingDuring centroid(A):  with A: SOLID Z ((((0/1 0/1 0/1,0/1 10/1 0/1,10/1 10/1 0/1,10/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 10/1,10/1 0/1 10/1,10/1 10/1 10/1,0/1 10/1 10/1,0/1 0/1 10/1)),((0/1 0/1 0/1,0/1 0/1 10/1,0/1 10/1 10/1,0/1 10/1 0/1,0/1 0/1 0/1)),((0/1 10/1 0/1,0/1 10/1 10/1,10/1 10/1 10/1,10/1 10/1 0/1,0/1 10/1 0/1)),((10/1 10/1 0/1,10/1 10/1 10/1,10/1 0/1 10/1,10/1 0/1 0/1,10/1 10/1 0/1)),((10/1 0/1 0/1,10/1 0/1 10/1,0/1 0/1 10/1,0/1 0/1 0/1,10/1 0/1 0/1))))SFCGAL::algorithm::Centroid of Solid failed at shell 0 with cause:
SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.unsupported type GeometryCollection in boundary operationunsupported type Solid in boundary operationunsupported type MultiSolid in boundary operationDuring centroid(A):  with A: GEOMETRYCOLLECTION Z (POINT Z (0/1 0/1 0/1),LINESTRING Z (0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1),POLYGON Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.During centroid(A):  with A: POLYHEDRALSURFACE Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Polygon failed at ring 0 with cause:
SFCGAL::algorithm::Centroid of LineString without 2D area is not valid.WKT parse error ())During centroid(A):  with A: TIN Z (((0/1 0/1 0/1,1/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 0/1 1/1,1/1 0/1 0/1,0/1 0/1 0/1)),((0/1 0/1 0/1,0/1 1/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1)),((1/1 0/1 0/1,0/1 0/1 1/1,0/1 1/1 0/1,1/1 0/1 0/1)))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.During centroid(A):  with A: TRIANGLE Z ((0/1 0/1 0/1,1/1 0/1 0/1,0/1 0/1 1/1,0/1 0/1 0/1))SFCGAL::algorithm::Centroid of Triangle without 2D area is not valid.</pre>
