From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Sat, 20 Jun 2026 13:58:00 +0000
Message-ID: <527987.c4758361536@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#issuecomment-4758361536
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527987`
Commit: `a935f073cc87575d6bc3a1a67c3fb1f4c420a04c`

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python313Packages.nifty8
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python314Packages.nifty8
- python314Packages.orbax-checkpoint

  :white_check_mark: 50 packages built:

- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.blackjax
- python313Packages.chex
- python313Packages.dm-haiku
- python313Packages.equinox
- python313Packages.flowmc
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.lineax
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pymanopt
- python313Packages.pyvers
- python313Packages.scikit-bio
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.treescope
- python314Packages.ale-py
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.blackjax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.minari
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.stable-baselines3
- python314Packages.tensordict
- python314Packages.treescope

---

Error logs: `aarch64-darwin`

python313Packages.nifty8
<pre>test/test_operators/test_jax.py::test_jax_energy[dom0]
test/test_operators/test_jax.py::test_jax_energy[dom1]
  /nix/var/nix/builds/nix-38661-1540725795/source/nifty8/operators/jax_operator.py:202: UserWarning: JaxLikelihoodEnergyOperator does not support normalized residuals yet. This mean that the inference works but the data residuals do not show up in e.g. `ift.minisanity`.
    warn(&quot;JaxLikelihoodEnergyOperator does not support normalized residuals &quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 4879 passed, 336 skipped, 37 warnings in 29.72s ================
[darwin01:41360] *** Process received signal ***
[darwin01:41360] Signal: Segmentation fault: 11 (11)
[darwin01:41360] Signal code: Invalid permissions (2)
[darwin01:41360] Failing at address: 0x0
[darwin01:41360] [ 0] 0   libsystem_platform.dylib            0x000000018a0dd6a4 _sigtramp + 56
[darwin01:41360] [ 1] 0   libprrte.3.dylib                    0x0000000100761178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41360] [ 2] 0   libprrte.3.dylib                    0x0000000100761178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41360] [ 3] 0   libprrte.3.dylib                    0x0000000100788d14 rte_init + 2028
[darwin01:41360] [ 4] 0   libprrte.3.dylib                    0x0000000100727d18 prte_init + 1064
[darwin01:41360] [ 5] 0   libprrte.3.dylib                    0x000000010073eea4 prte + 3920
[darwin01:41360] [ 6] 0   dyld                                0x0000000189d02b98 start + 6076
[darwin01:41360] *** End of error message ***
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 267: 41360 Segmentation fault: 11     /nix/store/jnasmmbi3vh2kxkkralbizxgx8rgzxr4-openmpi-5.0.10/bin/mpirun -n 2 --bind-to none python3 -m pytest test/test_mpi</pre>

python313Packages.orbax-checkpoint
<pre>SUBFAILED[value=123.456, abstract_value=0.0] orbax/checkpoint/experimental/v1/_src/handlers/leaf_handler_test.py::LeafHandlerTest::test_save_load2 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 379.44 seconds.
SUBFAILED[value=test, abstract_value=&lt;class &#x27;str&#x27;&gt;] orbax/checkpoint/experimental/v1/_src/handlers/leaf_handler_test.py::LeafHandlerTest::test_save_load3 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 386.63 seconds.
SUBFAILED[value=test, abstract_value=_] orbax/checkpoint/experimental/v1/_src/handlers/leaf_handler_test.py::LeafHandlerTest::test_save_load3 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 339.53 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_and_finalize0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 341.57 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_and_finalize1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 376.13 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_replacement_raises_error0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 392.26 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_replacement_raises_error1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 374.31 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_subtree_replacement_raises_error0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 368.86 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_subtree_replacement_raises_error1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 382.72 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_subtree_replacement_raises_error2 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 383.60 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_subtree_replacement_raises_error3 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 374.24 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_partial_save_with_mixed_handlers - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 312.37 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load2 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load3 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load4 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load_checkpointables0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load_checkpointables1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
= 26 failed, 2120 passed, 325 skipped, 200 deselected, 110 warnings in 7573.23s (2:06:13) =</pre>

python314Packages.nifty8
<pre>test/test_operators/test_jax.py::test_jax_energy[dom0]
test/test_operators/test_jax.py::test_jax_energy[dom1]
  /nix/var/nix/builds/nix-38661-1540725797/source/nifty8/operators/jax_operator.py:202: UserWarning: JaxLikelihoodEnergyOperator does not support normalized residuals yet. This mean that the inference works but the data residuals do not show up in e.g. `ift.minisanity`.
    warn(&quot;JaxLikelihoodEnergyOperator does not support normalized residuals &quot;

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=============== 4879 passed, 336 skipped, 37 warnings in 30.35s ================
[darwin01:41897] *** Process received signal ***
[darwin01:41897] Signal: Segmentation fault: 11 (11)
[darwin01:41897] Signal code: Invalid permissions (2)
[darwin01:41897] Failing at address: 0x0
[darwin01:41897] [ 0] 0   libsystem_platform.dylib            0x000000018a0dd6a4 _sigtramp + 56
[darwin01:41897] [ 1] 0   libprrte.3.dylib                    0x0000000100901178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41897] [ 2] 0   libprrte.3.dylib                    0x0000000100901178 prte_hwloc_base_get_topo_signature + 1084
[darwin01:41897] [ 3] 0   libprrte.3.dylib                    0x0000000100928d14 rte_init + 2028
[darwin01:41897] [ 4] 0   libprrte.3.dylib                    0x00000001008c7d18 prte_init + 1064
[darwin01:41897] [ 5] 0   libprrte.3.dylib                    0x00000001008deea4 prte + 3920
[darwin01:41897] [ 6] 0   dyld                                0x0000000189d02b98 start + 6076
[darwin01:41897] *** End of error message ***
/nix/store/h7wdlg8glf70h0y97apnwblbvrc3cwhl-stdenv-darwin/setup: line 267: 41897 Segmentation fault: 11     /nix/store/jnasmmbi3vh2kxkkralbizxgx8rgzxr4-openmpi-5.0.10/bin/mpirun -n 2 --bind-to none python3 -m pytest test/test_mpi</pre>

python314Packages.orbax-checkpoint
<pre>FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load2 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load3 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.01 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load4 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load_checkpointables0 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
FAILED orbax/checkpoint/experimental/v1/_src/layout/orbax_layout_multiprocess_test.py::OrbaxLayoutCompositeTest::test_save_load_checkpointables1 - TimeoutError: ChainedFuture completed 0/1 futures but timed out after 300.02 seconds.
=========================== warnings summary (final) ===========================
../../../../../../store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/ast.py:46
  /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/ast.py:46: RuntimeWarning: coroutine &#x27;NumpyHandler._background_serialize&#x27; was never awaited
    return compile(source, filename, mode, flags,
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

../../../../../../store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/ast.py:46
  /nix/store/aqilljq85wr5srwy6a9qj0q6qzgb72kn-python3-3.14.4/lib/python3.14/ast.py:46: RuntimeWarning: coroutine &#x27;BasePyTreeCheckpointHandler._write_metadata_after_commits&#x27; was never awaited
    return compile(source, filename, mode, flags,
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
= 26 failed, 2120 passed, 325 skipped, 200 deselected, 1550 warnings in 7572.57s (2:06:12) =</pre>
