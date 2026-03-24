From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyamg: fix build
Date: Tue, 24 Mar 2026 22:56:06 +0000
Message-ID: <502994.c4121949386@nixpkgs.nixlore.dev>
In-Reply-To: <502994@nixpkgs.nixlore.dev>
References: <502994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502994#issuecomment-4121949386
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502994`
Commit: [`2cd3a01b0b63c2d2a5e25190a93f5ce16d944003`](https://github.com/NixOS/nixpkgs/commit/2cd3a01b0b63c2d2a5e25190a93f5ce16d944003) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cd3a01b0b63c2d2a5e25190a93f5ce16d944003..pull/502994/head))
Merge: [`db3995f29ccd367f06f27a7c5fd28979193c50c8`](https://github.com/NixOS/nixpkgs/commit/db3995f29ccd367f06f27a7c5fd28979193c50c8)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/23515868094

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyamg
- python313Packages.pyamg.dist
- python314Packages.pyamg
- python314Packages.pyamg.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.pyamg
- python313Packages.pyamg.dist
- python314Packages.pyamg
- python314Packages.pyamg.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pyamg
- python314Packages.pyamg.dist

  :white_check_mark: 2 packages built:

- python313Packages.pyamg
- python313Packages.pyamg.dist

---

Error logs: `x86_64-darwin`

python314Packages.pyamg
<pre>  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10cd3628b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10cdeb265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10cd36508]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x55c8 [0x10cec2578]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10cebcda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10cd3628b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10cdeb265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_Call+0xb5 [0x10cd37025]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x419d [0x10cec114d]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10cebcda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10cd3628b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10cdeb265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10cd36508]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x55c8 [0x10cec2578]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10cebcda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10cd3628b]
  &lt;truncated rest of calls&gt;

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, _cyutility, scipy._cyutility, scipy._lib._ccallback_c, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._generator, numpy.random._mt19937, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._batched_linalg, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse.linalg._dsolve._superlu, scipy.sparse.linalg._eigen.arpack._arpacklib, scipy.sparse.linalg._propack, scipy.io.matlab._mio_utils, scipy.io.matlab._streams, scipy.io.matlab._mio5_utils (total: 35)
/nix/store/23cyzw7nqwbs94yg3m0jkimhknwgblgr-stdenv-darwin/setup: line 1778: 11402 Illegal instruction: 4     /nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/bin/python3.14 -c &quot;import pyamg; pyamg.test()&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pyamg
- python314Packages.pyamg.dist

  :white_check_mark: 2 packages built:

- python313Packages.pyamg
- python313Packages.pyamg.dist

---

Error logs: `aarch64-darwin`

python314Packages.pyamg
<pre>Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-4492-2062641757/ in /nix/store/n7va3sydkc9svl0rkv3fqk9a2p0s5yi6-python3.14-pyamg-5.3.0...
patching script interpreter paths in /nix/store/n7va3sydkc9svl0rkv3fqk9a2p0s5yi6-python3.14-pyamg-5.3.0
stripping (with command strip and flags -S) in  /nix/store/n7va3sydkc9svl0rkv3fqk9a2p0s5yi6-python3.14-pyamg-5.3.0/lib
checking for references to /nix/build/nix-4492-2062641757/ in /nix/store/l5m3b17hrzdqk5mgabcavq9l5r6q3cs7-python3.14-pyamg-5.3.0-dist...
patching script interpreter paths in /nix/store/l5m3b17hrzdqk5mgabcavq9l5r6q3cs7-python3.14-pyamg-5.3.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
Python version: 3.14.3 (main, Feb  3 2026, 15:32:20) [Clang 21.1.8 ]
pytest version: 9.0.2
scipy  version: 1.17.1
numpy  version: 2.4.2
pyamg  version: 5.3.0
........................................................................ [ 26%]
......../nix/store/4c9ajc7qmxd8kaanj1c9v0fbi60bn805-stdenv-darwin/setup: line 1778:  8866 Trace/BPT trap: 5          /nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/bin/python3.14 -c &quot;import pyamg; pyamg.test()&quot;</pre>
