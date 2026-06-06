From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.baseline: migrate to pyproject
Date: Sat, 06 Jun 2026 08:38:23 +0000
Message-ID: <528697.c4637989768@nixpkgs.nixlore.dev>
In-Reply-To: <528697@nixpkgs.nixlore.dev>
References: <528697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528697#issuecomment-4637989768
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528697`
Commit: [`c8685a3dab5e4ede9a136a7ad44e8d65e0fc53cd`](https://github.com/NixOS/nixpkgs/commit/c8685a3dab5e4ede9a136a7ad44e8d65e0fc53cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c8685a3dab5e4ede9a136a7ad44e8d65e0fc53cd..pull/528697/head))
Merge: [`1e0b7330764d05b498c5d8cad69756063d43ded8`](https://github.com/NixOS/nixpkgs/commit/1e0b7330764d05b498c5d8cad69756063d43ded8)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27057002178

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.exif
- python314Packages.exif.dist
- python314Packages.plum-py
- python314Packages.plum-py.dist

  :white_check_mark: 10 packages built:

- beeref
- beeref.dist
- python313Packages.baseline
- python313Packages.baseline.dist
- python313Packages.exif
- python313Packages.exif.dist
- python313Packages.plum-py
- python313Packages.plum-py.dist
- python314Packages.baseline
- python314Packages.baseline.dist

---

Error logs: `x86_64-linux`

python314Packages.plum-py
<pre>FAILED tests/structure/test_struct_default_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestSimpleSingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactorySingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactoryMultiDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestFmtArg::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestMethod::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_nesting.py::TestNested::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestSimple::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestRatio::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestNoCompute::test_implementation - AssertionError
======================= 18 failed, 1866 passed in 4.49s ========================
BASELINE UPDATE: /build/source/tests/structure/test_struct_bitfield_bitfields.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_bitfield_conformance.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_conformance.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_default_factory.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_dimmedmember.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_fmt_factory.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_nesting.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_sizedmember.py.update</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.exif
- python314Packages.exif.dist
- python314Packages.plum-py
- python314Packages.plum-py.dist

  :white_check_mark: 10 packages built:

- beeref
- beeref.dist
- python313Packages.baseline
- python313Packages.baseline.dist
- python313Packages.exif
- python313Packages.exif.dist
- python313Packages.plum-py
- python313Packages.plum-py.dist
- python314Packages.baseline
- python314Packages.baseline.dist

---

Error logs: `aarch64-linux`

python314Packages.plum-py
<pre>FAILED tests/structure/test_struct_default_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestSimpleSingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactorySingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactoryMultiDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestFmtArg::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestMethod::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_nesting.py::TestNested::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestSimple::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestRatio::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestNoCompute::test_implementation - AssertionError
======================= 18 failed, 1866 passed in 4.06s ========================
BASELINE UPDATE: /build/source/tests/structure/test_struct_bitfield_bitfields.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_bitfield_conformance.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_conformance.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_default_factory.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_dimmedmember.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_fmt_factory.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_nesting.py.update
BASELINE UPDATE: /build/source/tests/structure/test_struct_sizedmember.py.update</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- beeref
- beeref.dist
- python314Packages.exif
- python314Packages.exif.dist
- python314Packages.plum-py
- python314Packages.plum-py.dist

  :white_check_mark: 8 packages built:

- python313Packages.baseline
- python313Packages.baseline.dist
- python313Packages.exif
- python313Packages.exif.dist
- python313Packages.plum-py
- python313Packages.plum-py.dist
- python314Packages.baseline
- python314Packages.baseline.dist

---

Error logs: `x86_64-darwin`

python314Packages.plum-py
<pre>FAILED tests/structure/test_struct_default_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestSimpleSingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactorySingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactoryMultiDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestFmtArg::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestMethod::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_nesting.py::TestNested::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestSimple::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestRatio::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestNoCompute::test_implementation - AssertionError
======================= 18 failed, 1866 passed in 9.61s ========================
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_bitfield_bitfields.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_bitfield_conformance.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_conformance.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_default_factory.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_dimmedmember.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_fmt_factory.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_nesting.py.update
BASELINE UPDATE: /nix/build/nix-6183-4168438265/source/tests/structure/test_struct_sizedmember.py.update</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- beeref
- beeref.dist
- python314Packages.exif
- python314Packages.exif.dist
- python314Packages.plum-py
- python314Packages.plum-py.dist

  :white_check_mark: 8 packages built:

- python313Packages.baseline
- python313Packages.baseline.dist
- python313Packages.exif
- python313Packages.exif.dist
- python313Packages.plum-py
- python313Packages.plum-py.dist
- python314Packages.baseline
- python314Packages.baseline.dist

---

Error logs: `aarch64-darwin`

python314Packages.plum-py
<pre>FAILED tests/structure/test_struct_default_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestSimpleSingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactorySingleDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_dimmedmember.py::TestTypeFactoryMultiDim::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestFmtArg::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestMethod::test_implementation - AssertionError
FAILED tests/structure/test_struct_fmt_factory.py::TestProperty::test_implementation - AssertionError
FAILED tests/structure/test_struct_nesting.py::TestNested::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestSimple::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestRatio::test_implementation - AssertionError
FAILED tests/structure/test_struct_sizedmember.py::TestNoCompute::test_implementation - AssertionError
======================= 18 failed, 1866 passed in 6.58s ========================
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_bitfield_bitfields.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_bitfield_conformance.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_conformance.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_default_factory.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_dimmedmember.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_fmt_factory.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_nesting.py.update
BASELINE UPDATE: /nix/build/nix-10777-1822793976/source/tests/structure/test_struct_sizedmember.py.update</pre>
