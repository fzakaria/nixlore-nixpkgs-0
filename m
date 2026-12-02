From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] superlu_dist: 9.2.0 -> 9.3.1
Date: Wed, 02 Dec 2026 02:12:33 +0000
Message-ID: <595936.c7332588795@nixpkgs.nixlore.dev>
In-Reply-To: <595936@nixpkgs.nixlore.dev>
References: <595936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595936#issuecomment-7332588795
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 595936`
Commit: `be465062e0ad88a8ae968f3ac8a1833dbb96943a`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  ✅ 17 packages built:

- petsc
- getdp
- pflotran
- superlu_dist
- slepc
- python314Packages.petsc4py
- python314Packages.slepc4py
- precice
- python314Packages.petsctools
- python313Packages.petsctools
- python313Packages.petsc4py
- python313Packages.slepc4py
- python314Packages.pyprecice
- python313Packages.pyprecice
- dolfinx
- python314Packages.fenics-dolfinx
- python313Packages.fenics-dolfinx

---

python314Packages.firedrake
<pre>E   ImportError: /nix/store/4ll7say0xbdiv9lmb3lnhdk0wmwq2w84-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.13s
ERROR: found no collectors for /nix/store/4ll7say0xbdiv9lmb3lnhdk0wmwq2w84-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/4ll7say0xbdiv9lmb3lnhdk0wmwq2w84-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/4ll7say0xbdiv9lmb3lnhdk0wmwq2w84-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/4ll7say0xbdiv9lmb3lnhdk0wmwq2w84-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/b27pfnr0b9d0xqjfasrh6nr0lwpfp4zl-python3-3.14.10/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python313Packages.firedrake
<pre>E   ImportError: /nix/store/jcxxb6f47appvnrdr62iqi4bcg9nhbjn-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.13s
ERROR: found no collectors for /nix/store/jcxxb6f47appvnrdr62iqi4bcg9nhbjn-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/jcxxb6f47appvnrdr62iqi4bcg9nhbjn-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/jcxxb6f47appvnrdr62iqi4bcg9nhbjn-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/jcxxb6f47appvnrdr62iqi4bcg9nhbjn-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/lib/python3.13/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/mfgf8il6inzz4fk90aq1zjha52mn0mjl-python3-3.13.18/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>
