From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.islpy: 2026.1 -> 2026.2.2
Date: Mon, 05 Oct 2026 06:30:31 +0000
Message-ID: <565275.c5989318897@nixpkgs.nixlore.dev>
In-Reply-To: <565275@nixpkgs.nixlore.dev>
References: <565275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565275#issuecomment-5989318897
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565275`
Commit: `68161dd4ed362da3e9885ae6c3bf163e0e015292`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  ✅ 6 packages built:

- python313Packages.islpy
- python314Packages.nanobind_3
- python313Packages.nanobind_3
- python314Packages.loopy
- python314Packages.islpy
- python313Packages.loopy

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  ✅ 6 packages built:

- python313Packages.islpy
- python313Packages.nanobind_3
- python314Packages.islpy
- python314Packages.loopy
- python313Packages.loopy
- python314Packages.nanobind_3

---
### `aarch64-darwin`

  ✅ 8 packages built:

- python313Packages.nanobind_3
- python313Packages.islpy
- python313Packages.loopy
- python314Packages.nanobind_3
- python314Packages.islpy
- python314Packages.loopy
- python314Packages.firedrake
- python313Packages.firedrake

---

python314Packages.firedrake
<pre>E   ImportError: /nix/store/2acnswp5akqf8laac4ki1559f96vjdv0-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.07s
ERROR: found no collectors for /nix/store/2acnswp5akqf8laac4ki1559f96vjdv0-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/2acnswp5akqf8laac4ki1559f96vjdv0-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/2acnswp5akqf8laac4ki1559f96vjdv0-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/2acnswp5akqf8laac4ki1559f96vjdv0-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python313Packages.firedrake
<pre>E   ImportError: /nix/store/b590lnb3ny11nfz6d2b5swny6ry78cjw-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.07s
ERROR: found no collectors for /nix/store/b590lnb3ny11nfz6d2b5swny6ry78cjw-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/b590lnb3ny11nfz6d2b5swny6ry78cjw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/b590lnb3ny11nfz6d2b5swny6ry78cjw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b590lnb3ny11nfz6d2b5swny6ry78cjw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

---

python314Packages.firedrake
<pre>dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/ufuncobject.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petsc.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscbt.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscdm.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscdmlabel.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscdmplex.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscdmswarm.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscdmtypes.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscis.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscmat.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscpc.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscsf.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscsnes.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscsys.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include/petscvec.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/arrayobject.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/arrayscalars.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/ndarrayobject.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/ndarraytypes.h won&#x27;t be automatically included in the manifest: the path must be relative
dependency /nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include/numpy/ufuncobject.h won&#x27;t be automatically</pre>

python313Packages.firedrake
<pre>E   ImportError: /nix/store/xf2681yj9gx2bc7cphl76i34fappad9a-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-aarch64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.33s
ERROR: found no collectors for /nix/store/xf2681yj9gx2bc7cphl76i34fappad9a-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/xf2681yj9gx2bc7cphl76i34fappad9a-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/xf2681yj9gx2bc7cphl76i34fappad9a-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xf2681yj9gx2bc7cphl76i34fappad9a-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>
