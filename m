From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.orbax-checkpoint: 0.11.30 -> 0.11.33
Date: Fri, 13 Mar 2026 02:22:17 +0000
Message-ID: <499410.c4051889848@nixpkgs.nixlore.dev>
In-Reply-To: <499410@nixpkgs.nixlore.dev>
References: <499410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499410#issuecomment-4051889848
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 499410 --skip-package-regex torchrl`
Commit: `4a9279e959504c260c19bb78b7eaf37edfe029d5`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.distrax
- python313Packages.distrax.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.rlax
- python313Packages.rlax.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist

  :white_check_mark: 66 packages built:

- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.arviz
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.deepface
- python313Packages.deepface.dist
- python313Packages.edward
- python313Packages.edward.dist
- python313Packages.evosax
- python313Packages.evosax.dist
- python313Packages.flax
- python313Packages.flax.dist
- python313Packages.flowjax
- python313Packages.flowjax.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.keras
- python313Packages.keras.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.mhcflurry
- python313Packages.mhcflurry.dist
- python313Packages.mtcnn
- python313Packages.mtcnn.dist
- python313Packages.numpyro
- python313Packages.numpyro.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python313Packages.retinaface
- python313Packages.retinaface.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tensorflow-probability
- python313Packages.tensorflow-probability.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.torchtitan
- python313Packages.torchtitan.dist
- python313Packages.tyro
- python313Packages.tyro.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.vqgan-jax
- python313Packages.vqgan-jax.dist
- python313Packages.waymax
- python313Packages.waymax.dist
- python314Packages.orbax-checkpoint
- python314Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python313Packages.distrax
<pre>distrax/_src/utils/conversion_test.py::AsFloatArrayTest::test_on_invalid_array5
  /build/source/distrax/_src/utils/conversion_test.py:175: UserWarning: Explicitly requested dtype complex128 requested in zeros is not available, and will be truncated to dtype complex64. To enable more dtypes, set the jax_enable_x64 configuration option or the JAX_ENABLE_X64 shell environment variable. See https://github.com/jax-ml/jax#current-gotchas for more.
    x = jnp.zeros([], dtype)

distrax/_src/utils/math_test.py::MathTest::test_multiply_no_nan_grads
  /build/source/distrax/_src/utils/math.py:75: DeprecationWarning: jax.core.get_aval is deprecated; use jax.typeof instead.
    primal_aval = jax_core.get_aval(primal_out)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_survival
  /build/source/distrax/_src/distributions/von_mises_test.py:329: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(surv), logsurv, atol=1e-4, rtol=1e-4)

distrax/_src/distributions/von_mises_test.py::VonMisesTest::test_von_mises_log_cdf
  /build/source/distrax/_src/distributions/von_mises_test.py:320: RuntimeWarning: divide by zero encountered in log
    np.testing.assert_allclose(np.log(cdf), logcdf, atol=1e-4, rtol=1e-4)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED distrax/_src/bijectors/diag_plus_low_rank_linear_test.py::DiagPlusLowRankLinearTest::test_raises_on_invalid_input_shape - execnet.gateway_base.DumpError: can&#x27;t serialize &lt;class &#x27;method&#x27;&gt;
=== 1 failed, 5714 passed, 1025 skipped, 2596 warnings in 233.97s (0:03:53) ====</pre>

python313Packages.unsloth-zoo
<pre>Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/p3s3pbr862x8a3g83576dd2a36j3swqc-unsloth_zoo-2026.1.3.tar.gz
source root is unsloth_zoo-2026.1.3
setting SOURCE_DATE_EPOCH to timestamp 1768486551 of file &quot;unsloth_zoo-2026.1.3/setup.cfg&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/10qmhvllmjncv0kxms7sp3krc6b65x1z-dont-require-unsloth.patch
patching file unsloth_zoo/__init__.py
Hunk #1 FAILED at 64.
Hunk #2 FAILED at 75.
2 out of 2 hunks FAILED -- saving rejects to file unsloth_zoo/__init__.py.rej</pre>
