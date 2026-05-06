From: "SkohTV" <SkohTV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pyfaidx: 0.9.0.3 -> 0.9.0.4; python3Packages.cnvkit: 0.9.12 -> 0.9.13
Date: Wed, 06 May 2026 22:52:59 +0000
Message-ID: <517438.c4392785469@nixpkgs.nixlore.dev>
In-Reply-To: <517438@nixpkgs.nixlore.dev>
References: <517438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517438#issuecomment-4392785469
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#517438](https://github.com/NixOS/nixpkgs/pull/517438)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517438`
Commit: [`c9ff83a4d1016d231cf9f87b2e8923e11e8dd790`](https://github.com/NixOS/nixpkgs/commit/c9ff83a4d1016d231cf9f87b2e8923e11e8dd790) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c9ff83a4d1016d231cf9f87b2e8923e11e8dd790..pull/517438/head))
Merge: [`4da2951ae39e8a5b1a8896fa9a80aa1689cc3fd3`](https://github.com/NixOS/nixpkgs/commit/4da2951ae39e8a5b1a8896fa9a80aa1689cc3fd3)

Logs: https://github.com/SkohTV/nixpkgs-review-gha/actions/runs/25461626792

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

---

Error logs: `x86_64-linux`

python313Packages.cnvkit
<pre>See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_commands.py::CommandTests::test_segment_parallel - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_r.py::RTests::test_cbs - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
================= 4 failed, 64 passed, 2 deselected in 52.77s ==================</pre>

python314Packages.cnvkit
<pre>    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
_______________________ ERROR collecting test/test_r.py ________________________
test/test_r.py:14: in &lt;module&gt;
    import cnvlib
cnvlib/__init__.py:6: in &lt;module&gt;
    from .commands import *
cnvlib/commands.py:479: in &lt;module&gt;
    type=argparse.FileType(&quot;w&quot;),
         ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/cgk2ykijyaadc1687r0w4psf8pi1fdyc-python3-3.14.3/lib/python3.14/argparse.py:1353: in __init__
    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
=========================== short test summary info ============================
ERROR test/test_cnvlib.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_commands.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_genome.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_r.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 5.57s ===============================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

---

Error logs: `aarch64-linux`

python313Packages.cnvkit
<pre>See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_commands.py::CommandTests::test_segment_parallel - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_r.py::RTests::test_cbs - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
================= 4 failed, 64 passed, 2 deselected in 36.67s ==================</pre>

python314Packages.cnvkit
<pre>    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
_______________________ ERROR collecting test/test_r.py ________________________
test/test_r.py:14: in &lt;module&gt;
    import cnvlib
cnvlib/__init__.py:6: in &lt;module&gt;
    from .commands import *
cnvlib/commands.py:479: in &lt;module&gt;
    type=argparse.FileType(&quot;w&quot;),
         ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/813mwq39h8kq26zl587zy4i5q6084xy9-python3-3.14.3/lib/python3.14/argparse.py:1353: in __init__
    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
=========================== short test summary info ============================
ERROR test/test_cnvlib.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_commands.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_genome.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_r.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 2.88s ===============================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

---

Error logs: `x86_64-darwin`

python313Packages.cnvkit
<pre>See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_commands.py::CommandTests::test_segment_parallel - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_r.py::RTests::test_cbs - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
============ 3 failed, 65 passed, 2 deselected in 323.68s (0:05:23) ============</pre>

python314Packages.cnvkit
<pre>    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
_______________________ ERROR collecting test/test_r.py ________________________
test/test_r.py:14: in &lt;module&gt;
    import cnvlib
cnvlib/__init__.py:6: in &lt;module&gt;
    from .commands import *
cnvlib/commands.py:479: in &lt;module&gt;
    type=argparse.FileType(&quot;w&quot;),
         ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/argparse.py:1353: in __init__
    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
=========================== short test summary info ============================
ERROR test/test_cnvlib.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_commands.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_genome.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_r.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 53.76s ==============================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.cnvkit
- python313Packages.cnvkit.dist
- python314Packages.cnvkit
- python314Packages.cnvkit.dist

  :white_check_mark: 4 packages built:

- python313Packages.pyfaidx
- python313Packages.pyfaidx.dist
- python314Packages.pyfaidx
- python314Packages.pyfaidx.dist

---

Error logs: `aarch64-darwin`

python313Packages.cnvkit
<pre>See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_commands.py::CommandTests::test_segment_parallel - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
FAILED test/test_r.py::RTests::test_cbs - FutureWarning: ChainedAssignmentError: behaviour will change in pandas 3.0!
You are setting values through chained assignment. Currently this works in certain cases, but when using Copy-on-Write (which will become the default behaviour in pandas 3.0) this will never work to update the original DataFrame or Series, because the intermediate object on which we are setting values will behave as a copy.
A typical example is when you are setting values in a column of a DataFrame, like:

df[&quot;col&quot;][row_indexer] = value

Use `df.loc[row_indexer, &quot;col&quot;] = values` instead, to perform the assignment in a single step and ensure this keeps updating the original `df`.

See the caveats in the documentation: https://pandas.pydata.org/pandas-docs/stable/user_guide/indexing.html#returning-a-view-versus-a-copy
============ 3 failed, 65 passed, 2 deselected in 131.41s (0:02:11) ============</pre>

python314Packages.cnvkit
<pre>    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
_______________________ ERROR collecting test/test_r.py ________________________
test/test_r.py:14: in &lt;module&gt;
    import cnvlib
cnvlib/__init__.py:6: in &lt;module&gt;
    from .commands import *
cnvlib/commands.py:479: in &lt;module&gt;
    type=argparse.FileType(&quot;w&quot;),
         ^^^^^^^^^^^^^^^^^^^^^^
/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/argparse.py:1353: in __init__
    warnings.warn(
E   PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
=========================== short test summary info ============================
ERROR test/test_cnvlib.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_commands.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_genome.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
ERROR test/test_r.py - PendingDeprecationWarning: FileType is deprecated. Simply open files after parsing arguments.
!!!!!!!!!!!!!!!!!!! Interrupted: 4 errors during collection !!!!!!!!!!!!!!!!!!!!
============================== 4 errors in 10.31s ==============================</pre>
