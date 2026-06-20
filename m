From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.jax: 0.10.0 -> 0.10.2
Date: Sat, 20 Jun 2026 13:58:05 +0000
Message-ID: <527987.c4758361969@nixpkgs.nixlore.dev>
In-Reply-To: <527987@nixpkgs.nixlore.dev>
References: <527987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527987#issuecomment-4758361969
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527987`
Commit: `a935f073cc87575d6bc3a1a67c3fb1f4c420a04c`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 7 packages failed to build:

- frigate
- python313Packages.bambi
- python313Packages.blackjax
- python313Packages.brax
- python313Packages.jaxopt
- python314Packages.blackjax
- python314Packages.jaxopt

  :white_check_mark: 85 packages built:

- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.chex
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.equinox
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flowmc
- python313Packages.gymnasium
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jmp
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.lineax
- python313Packages.mtcnn
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pettingzoo
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.pyvers
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.scanpy
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.treescope
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.mujoco-mjx
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.orbax-checkpoint
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scanpy
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm
- vllm

  :x: 3 packages failed to build:

- python313Packages.bambi
- python313Packages.blackjax
- python314Packages.blackjax

  :white_check_mark: 84 packages built:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.anndata
- python313Packages.array-api-compat
- python313Packages.augmax
- python313Packages.brax
- python313Packages.chex
- python313Packages.cleanlab
- python313Packages.daft
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-haiku
- python313Packages.edward
- python313Packages.equinox
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.flowmc
- python313Packages.gymnasium
- python313Packages.hoptorch
- python313Packages.jax
- python313Packages.jax-cuda12-pjrt
- python313Packages.jax-cuda12-plugin
- python313Packages.jaxlib (python313Packages.jaxlib-bin)
- python313Packages.jaxopt
- python313Packages.jmp
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.lineax
- python313Packages.mtcnn
- python313Packages.mujoco-mjx
- python313Packages.nifty8
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optax
- python313Packages.optimistix
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.outlines
- python313Packages.paramax
- python313Packages.pettingzoo
- python313Packages.pymanopt
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.pyvers
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.scikit-bio
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensordict
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.treescope
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.anndata
- python314Packages.array-api-compat
- python314Packages.augmax
- python314Packages.chex
- python314Packages.dm-haiku
- python314Packages.equinox
- python314Packages.flowmc
- python314Packages.hoptorch
- python314Packages.jax
- python314Packages.jax-cuda12-pjrt
- python314Packages.jax-cuda12-plugin
- python314Packages.jaxlib (python314Packages.jaxlib-bin)
- python314Packages.jaxopt
- python314Packages.jmp
- python314Packages.lineax
- python314Packages.mujoco-mjx
- python314Packages.nifty8
- python314Packages.optax
- python314Packages.optimistix
- python314Packages.orbax-checkpoint
- python314Packages.paramax
- python314Packages.pyvers
- python314Packages.scikit-bio
- python314Packages.tensordict
- python314Packages.treescope

---

Error logs: `x86_64-linux`

python313Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.88664353
E       Max relative difference among violations: 0.88664353
E        ACTUAL: array(1.886644, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.8866435
1.6601226
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 710 passed, 1 skipped in 362.25s (0:06:02) =============</pre>

python313Packages.jaxopt
<pre>tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev1
  /build/source/jaxopt/_src/scipy_wrappers.py:341: RuntimeWarning: Method Powell does not use gradient information (jac).
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev2
  /build/source/jaxopt/_src/scipy_wrappers.py:341: OptimizeWarning: Unknown solver options: maxiter
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyRootFindingTest::test_broyden
  /nix/store/8ks33136i68asgf0r3hiydyxn2gm61z1-python3.13-scipy-1.17.1/lib/python3.13/site-packages/scipy/optimize/_root.py:263: RuntimeWarning: Method broyden1 does not use the jacobian (jac).
    _warn_jac_unused(jac, method)

tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev0
  /build/source/jaxopt/_src/scipy_wrappers.py:341: RuntimeWarning: Method Nelder-Mead does not use gradient information (jac).
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/anderson_wrapper_test.py::AndersonWrapperTest::test_wrapper_grad - AssertionError:
====== 1 failed, 543 passed, 6 skipped, 233 warnings in 371.48s (0:06:11) ======</pre>

python314Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.88664353
E       Max relative difference among violations: 0.88664353
E        ACTUAL: array(1.886644, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.8866435
1.6601226
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 710 passed, 1 skipped in 361.03s (0:06:01) =============</pre>

python314Packages.jaxopt
<pre>tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev2
  /build/source/jaxopt/_src/scipy_wrappers.py:341: OptimizeWarning: Unknown solver options: maxiter
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev0
  /build/source/jaxopt/_src/scipy_wrappers.py:341: RuntimeWarning: Method Nelder-Mead does not use gradient information (jac).
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyMinimizeTest::test_no_njev1
  /build/source/jaxopt/_src/scipy_wrappers.py:341: RuntimeWarning: Method Powell does not use gradient information (jac).
    res = osp.optimize.minimize(scipy_fun, jnp_to_onp(init_params, self.dtype),

tests/scipy_wrappers_test.py::ScipyRootFindingTest::test_broyden
  /nix/store/rbn6501yiryrq5j873010vr2x74i208n-python3.14-scipy-1.17.1/lib/python3.14/site-packages/scipy/optimize/_root.py:263: RuntimeWarning: Method broyden1 does not use the jacobian (jac).
    _warn_jac_unused(jac, method)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/anderson_wrapper_test.py::AndersonWrapperTest::test_wrapper_grad - AssertionError:
====== 1 failed, 543 passed, 6 skipped, 233 warnings in 371.88s (0:06:11) ======</pre>

---

python313Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.88661337
E       Max relative difference among violations: 0.88661337
E        ACTUAL: array(1.886613, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.8866134
1.6601895
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 709 passed, 1 skipped in 124.52s (0:02:04) =============</pre>

python314Packages.blackjax
<pre>        print(np.mean(scale_samples))
        print(np.mean(coefs_samples))

&gt;       np.testing.assert_allclose(np.mean(scale_samples), 1.0, atol=1e-1)
E       AssertionError:
E       Not equal to tolerance rtol=1e-07, atol=0.1
E
E       Mismatched elements: 1 / 1 (100%)
E       Max absolute difference among violations: 0.88661337
E       Max relative difference among violations: 0.88661337
E        ACTUAL: array(1.886613, dtype=float32)
E        DESIRED: array(1.)

tests/mcmc/test_sampling.py:787: AssertionError
----------------------------- Captured stdout call -----------------------------
1.8866134
1.6601895
=========================== short test summary info ============================
FAILED tests/mcmc/test_sampling.py::LinearRegressionTest::test_laps - AssertionError:
============= 1 failed, 709 passed, 1 skipped in 121.09s (0:02:01) =============</pre>
