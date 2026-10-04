From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.islpy: 2026.1 -> 2026.2.2
Date: Sun, 04 Oct 2026 12:13:43 +0000
Message-ID: <565275.c5979803446@nixpkgs.nixlore.dev>
In-Reply-To: <565275@nixpkgs.nixlore.dev>
References: <565275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565275#issuecomment-5979803446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565275`
Commit: `5ce62a1e891a96b74e4953ed7c7a711f878cf1c0`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.firedrake
- python313Packages.firedrake

  ✅ 4 packages built:

- python314Packages.islpy
- python313Packages.islpy
- python314Packages.loopy
- python313Packages.loopy

---
### `aarch64-linux`

  ❌ 2 packages failed to build:

- python313Packages.firedrake
- python314Packages.firedrake

  ✅ 4 packages built:

- python313Packages.islpy
- python314Packages.islpy
- python314Packages.loopy
- python313Packages.loopy

---
### `aarch64-darwin`

  ✅ 6 packages built:

- python313Packages.islpy
- python314Packages.islpy
- python313Packages.loopy
- python314Packages.loopy
- python313Packages.firedrake
- python314Packages.firedrake

---

python314Packages.firedrake
<pre>E   ImportError: /nix/store/ch158cr60zliwb3wqw2m7qv1x72z2mb2-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/cython/supermeshimpl.cpython-314-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.08s
ERROR: found no collectors for /nix/store/ch158cr60zliwb3wqw2m7qv1x72z2mb2-python3.14-firedrake-2026.4.1/lib/python3.14/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/ch158cr60zliwb3wqw2m7qv1x72z2mb2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/ch158cr60zliwb3wqw2m7qv1x72z2mb2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ch158cr60zliwb3wqw2m7qv1x72z2mb2-python3.14-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/lib/python3.14/subprocess.py&quot;, line 578, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/lb41b0anx1f98y9y5s9mdv97gjgsq740-python3-3.14.7/bin/python3.14&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python313Packages.firedrake
<pre>E   ImportError: /nix/store/x6ggj3r8n91hd2lj1hfyjs1jgcj22mdm-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-x86_64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.07s
ERROR: found no collectors for /nix/store/x6ggj3r8n91hd2lj1hfyjs1jgcj22mdm-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/x6ggj3r8n91hd2lj1hfyjs1jgcj22mdm-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/x6ggj3r8n91hd2lj1hfyjs1jgcj22mdm-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/x6ggj3r8n91hd2lj1hfyjs1jgcj22mdm-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/3gzjs8czrk47y7cpmr44jc568vqpb2p5-python3-3.13.15/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

---

python313Packages.firedrake
<pre>E   ImportError: /nix/store/82g9mmk9vm3gggmw39vmvjzv923zr1gw-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/cython/supermeshimpl.cpython-313-aarch64-linux-gnu.so: undefined symbol: _ZN12SpatialIndex5RTree25createAndBulkLoadNewRTreeENS0_14BulkLoadMethodERNS_11IDataStreamERNS_15IStorageManagerERN5Tools11PropertySetERl
=========================== short test summary info ============================
ERROR tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py
1 error in 0.06s
ERROR: found no collectors for /nix/store/82g9mmk9vm3gggmw39vmvjzv923zr1gw-python3.13-firedrake-2026.4.1/lib/python3.13/site-packages/firedrake/_check/tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix

Traceback (most recent call last):
  File &quot;/nix/store/82g9mmk9vm3gggmw39vmvjzv923zr1gw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 97, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/store/82g9mmk9vm3gggmw39vmvjzv923zr1gw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 52, in main
    run_tests(tests, nprocs, args.mpiexec)
    ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/82g9mmk9vm3gggmw39vmvjzv923zr1gw-python3.13-firedrake-2026.4.1/bin/.firedrake-check-wrapped&quot;, line 93, in run_tests
    subprocess.run(cmd, cwd=test_dir, check=True)
    ~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/lib/python3.13/subprocess.py&quot;, line 577, in run
    raise CalledProcessError(retcode, process.args,
                             output=stdout, stderr=stderr)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/v3n38bhgkjylj7wxk2shklk6yavasxnh-python3-3.13.15/bin/python3.13&#x27;, &#x27;-m&#x27;, &#x27;pytest&#x27;, &#x27;--quiet&#x27;, &#x27;-p&#x27;, &#x27;no:cacheprovider&#x27;, &#x27;-m&#x27;, &#x27;parallel[1]&#x27;, &#x27;tests/firedrake/regression/test_stokes_mini.py::test_stokes_mini&#x27;, &#x27;tests/firedrake/regression/test_locate_cell.py&#x27;, &#x27;tests/firedrake/supermesh/test_assemble_mixed_mass_matrix.py::test_assemble_mixed_mass_matrix[2-CG-CG-0-0]&#x27;, &#x27;tests/firedrake/regression/test_matrix_free.py::test_fieldsplitting[parameters3-cofunc_rhs-variational]&#x27;, &#x27;tests/firedrake/regression/test_nullspace.py::test_near_nullspace&#x27;]&#x27; returned non-zero exit status 4.</pre>

python314Packages.firedrake
<pre>44157 |   PetscInt __pyx_v_size;
      |            ^~~~~~~~~~~~
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/dmcommon.o -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -lpetsc -o build/lib.linux-aarch64-cpython-314/firedrake/cython/dmcommon.cpython-314-aarch64-linux-gnu.so
building &#x27;firedrake.cython.extrusion_numbering&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Ifiredrake/cython -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib/python3.14/site-packages/petsc4py/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/include/python3.14 -c firedrake/cython/extrusion_numbering.c -o build/temp.linux-aarch64-cpython-314/firedrake/cython/extrusion_numbering.o -I/nix/store/wagbpvc822zskdj83hi011ab1mk040z4-openmpi-5.0.11-dev/include -L/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,-rpath -Wl,/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,--enable-new-dtags -lmpi
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/extrusion_numbering.o -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -lpetsc -o build/lib.linux-aarch64-cpython-314/firedrake/cython/extrusion_numbering.cpython-314-aarch64-linux-gnu.so
building &#x27;firedrake.cython.hdf5interface&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib/python3.14/site-packages/petsc4py/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/include/python3.14 -c firedrake/cython/hdf5interface.c -o build/temp.linux-aarch64-cpython-314/firedrake/cython/hdf5interface.o -I/nix/store/wagbpvc822zskdj83hi011ab1mk040z4-openmpi-5.0.11-dev/include -L/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,-rpath -Wl,/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,--enable-new-dtags -lmpi -I/nix/store/zbrzj8gmr4v9l477vq3n1zd5d6qlgzmb-hdf5-fortran-mpi-1.14.6-dev/include
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/hdf5interface.o -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -lpetsc -o build/lib.linux-aarch64-cpython-314/firedrake/cython/hdf5interface.cpython-314-aarch64-linux-gnu.so -L/nix/store/z21hahxr8gzyn5rmb7gli11d48lsla12-hdf5-fortran-mpi-1.14.6/lib -lhdf5_hl -lhdf5
building &#x27;firedrake.cython.mgimpl&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Ifiredrake/cython -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib/python3.14/site-packages/petsc4py/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/include/python3.14 -c firedrake/cython/mgimpl.c -o build/temp.linux-aarch64-cpython-314/firedrake/cython/mgimpl.o -I/nix/store/wagbpvc822zskdj83hi011ab1mk040z4-openmpi-5.0.11-dev/include -L/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,-rpath -Wl,/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,--enable-new-dtags -lmpi
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/mgimpl.o -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -lpetsc -o build/lib.linux-aarch64-cpython-314/firedrake/cython/mgimpl.cpython-314-aarch64-linux-gnu.so
building &#x27;firedrake.cython.patchimpl&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Ifiredrake/cython -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib/python3.14/site-packages/petsc4py/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/include/python3.14 -c firedrake/cython/patchimpl.c -o build/temp.linux-aarch64-cpython-314/firedrake/cython/patchimpl.o -I/nix/store/wagbpvc822zskdj83hi011ab1mk040z4-openmpi-5.0.11-dev/include -L/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,-rpath -Wl,/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,--enable-new-dtags -lmpi
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/patchimpl.o -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -Wl,--enable-new-dtags,-rpath,/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib -lpetsc -o build/lib.linux-aarch64-cpython-314/firedrake/cython/patchimpl.cpython-314-aarch64-linux-gnu.so
building &#x27;firedrake.cython.spatialindex&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-packages/numpy/_core/include -I/nix/store/sgg2zdb1fylz6nwppxlhkhi31pfr7sbw-libspatialindex-2.1.0/include -I/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/include/python3.14 -c firedrake/cython/spatialindex.c -o build/temp.linux-aarch64-cpython-314/firedrake/cython/spatialindex.o -I/nix/store/wagbpvc822zskdj83hi011ab1mk040z4-openmpi-5.0.11-dev/include -L/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,-rpath -Wl,/nix/store/r4r6g1yg9hqvc85rqr7hgini96iy96rk-openmpi-5.0.11/lib -Wl,--enable-new-dtags -lmpi
gcc -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.8.0/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-util-linux-minimal-2.42.3-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.6/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.8.4/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.3.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-3.5.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.53.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-mpdecimal-4.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.8.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zstd-1.5.7/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bluez-headers-5.87/lib -L/nix/store/5g0149dc72bz1rdxjc10qnr4vdh9yp1x-tzdata-2026d/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.26-lib/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-8.3p3/lib build/temp.linux-aarch64-cpython-314/firedrake/cython/spatialindex.o -L/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib -Wl,--enable-new-dtags,-rpath,/nix/store/81ag9nxz1flw3xjkv1vvqg8y2ipx2ins-python3-3.14.7/lib/python3.14/site-packages/Rtree.libs -Wl,--enable-new-dtags,-rpath,/build/.home/.local/lib/python3.14/site-packages/Rtree.libs -o build/lib.linux-aarch64-cpython-314/firedrake/cython/spatialindex.cpython-314-aarch64-linux-gnu.so /nix/store/sgg2zdb1fylz6nwppxlhkhi31pfr7sbw-libspatialindex-2.1.0/lib/libspatialindex_c.so
building &#x27;firedrake.cython.supermeshimpl&#x27; extension
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -Ifiredrake/cython -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/lib/python3.14/site-packages/petsc4py/include -I/nix/store/xp8976afj2gc826pc8aixxsgadzsf2d3-petsc-3.25.5/include -I/nix/store/djig1nih7wba6mbggx574kv9aaxrxaps-python3.14-numpy-2.5.2/lib/python3.14/site-</pre>
