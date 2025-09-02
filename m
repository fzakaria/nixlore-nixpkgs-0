From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chex: 0.1.90 -> 0.1.91
Date: Tue, 02 Sep 2025 00:45:58 +0000
Message-ID: <439372.c3243470645@nixpkgs.nixlore.dev>
In-Reply-To: <439372@nixpkgs.nixlore.dev>
References: <439372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439372#issuecomment-3243470645
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439372`
Commit: `c8df60c61e9824e3f69346fcd5e92af194093374`

---
### `x86_64-linux`

  :x: 24 packages failed to build:

- python312Packages.blackjax
- python312Packages.blackjax.dist
- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.equinox
- python312Packages.equinox.dist
- python312Packages.flowmc
- python312Packages.flowmc.dist
- python312Packages.lineax
- python312Packages.lineax.dist
- python312Packages.optimistix
- python312Packages.optimistix.dist
- python312Packages.paramax
- python312Packages.paramax.dist
- python313Packages.equinox
- python313Packages.equinox.dist
- python313Packages.flowmc
- python313Packages.flowmc.dist
- python313Packages.lineax
- python313Packages.lineax.dist
- python313Packages.optimistix
- python313Packages.optimistix.dist
- python313Packages.paramax
- python313Packages.paramax.dist

  :white_check_mark: 54 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.chex
- python312Packages.chex.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.jaxopt
- python312Packages.jaxopt.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.optax
- python312Packages.optax.dist
- python312Packages.optax.testsout
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.tyro
- python312Packages.tyro.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.vqgan-jax
- python312Packages.vqgan-jax.dist
- python312Packages.waymax
- python312Packages.waymax.dist
- python313Packages.blackjax
- python313Packages.blackjax.dist
- python313Packages.chex
- python313Packages.chex.dist
- python313Packages.jaxopt
- python313Packages.jaxopt.dist
- python313Packages.optax
- python313Packages.optax.dist
- python313Packages.optax.testsout
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python312Packages.blackjax
<pre>        result = loop(smc_kernel, init_particles, initial_parameters)
        self.assert_linear_regression_test_case(result.sampler_state)
        assert set(result.parameter_override.keys()) == {
            &quot;step_size&quot;,
            &quot;num_integration_steps&quot;,
            &quot;inverse_mass_matrix&quot;,
        }
        assert result.parameter_override[&quot;step_size&quot;].shape == (num_particles,)
        assert result.parameter_override[&quot;num_integration_steps&quot;].shape == (
            num_particles,
        )
        assert all(result.parameter_override[&quot;step_size&quot;] &gt; 0)
&gt;       assert all(result.parameter_override[&quot;num_integration_steps&quot;] &gt; 0)
E       assert False
E        +  where False = all(Array([ 38,  42,  49,  23, 101,  38,  33,  36,  33,  35,  36,  32,  48,\n        38,  35,  46,  38,  36,  46,  51,  55,...78,  83,  82,  88,  81,  70,  91,  79,  81,  72,  72,\n        43,  47,  44,  44,  18,  47,  17,  14,  20], dtype=int32) &gt; 0)

tests/smc/test_pretuning.py:282: AssertionError
=========================== short test summary info ============================
FAILED tests/smc/test_pretuning.py::PretuningSMCTest::test_adaptive_tempered__with_jit - assert False
============ 1 failed, 458 passed, 1 skipped in 2117.06s (0:35:17) =============</pre>

python312Packages.brax
<pre>brax/training/agents/ars/train_test.py::ARSTest::testModelEncoding0
brax/training/agents/ars/train_test.py::ARSTest::testTrainDomainRandomize
  /nix/store/50z9w33cn5mvwgqrfljh8xz1d002vhsi-python3.12-jax-0.7.1/lib/python3.12/site-packages/jax/_src/numpy/reductions.py:1264: DeprecationWarning: jnp.std: where must be None or a boolean array; got dtype=int32.
    where = check_where(&quot;std&quot;, where)

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl
  /build/source/brax/mjx/pipeline.py:77: DeprecationWarning: Accessing `contact` directly from `Data` is deprecated. Access it via `data._impl.contact` instead.
    brax_contact = _reformat_contact(sys, data.contact)

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
  /build/source/brax/mjx/pipeline.py:112: DeprecationWarning: Accessing `ncon` directly from `Data` is deprecated. Access it via `data._impl.ncon` instead.
    if data.ncon &gt; 0:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/envs/env_test.py::EnvTest::testSpeed1 - AssertionError: Array(954.35077, dtype=float32) not greater than 990.0
=========== 1 failed, 331 passed, 366 warnings in 775.89s (0:12:55) ============</pre>

python312Packages.equinox
<pre>            return jax.linearize(loop, init_xs)

        size = 100_000
        # nontrivial batch size is important to ensure that the `.at[].set()` is really a
        # scatter, and that XLA doesn&#x27;t optimise it into a dynamic_update_slice. (Which
        # can be switched with `select` in the compiler.)
        args = jnp.array([0, 1]), jnp.zeros((2, size))
        f(*args)  # compile

        speed = timeit.timeit(lambda: f(*args), number=1)
&gt;       assert speed &lt; 20
E       assert 71.72403945296537 &lt; 20

tests/test_while_loop.py:514: AssertionError
----------------------------- Captured stdout call -----------------------------
stop_gradient_perturb_val (False, False, False, (False, True))
=========================== short test summary info ============================
FAILED tests/test_while_loop.py::test_speed_buffer_while[True] - assert 109.28305067901965 &lt; 20
FAILED tests/test_while_loop.py::test_speed_buffer_while[False] - assert 71.72403945296537 &lt; 20
============= 2 failed, 451 passed, 1 skipped in 390.68s (0:06:30) =============</pre>

python313Packages.equinox
<pre>            return jax.linearize(loop, init_xs)

        size = 100_000
        # nontrivial batch size is important to ensure that the `.at[].set()` is really a
        # scatter, and that XLA doesn&#x27;t optimise it into a dynamic_update_slice. (Which
        # can be switched with `select` in the compiler.)
        args = jnp.array([0, 1]), jnp.zeros((2, size))
        f(*args)  # compile

        speed = timeit.timeit(lambda: f(*args), number=1)
&gt;       assert speed &lt; 20
E       assert 130.49504766898463 &lt; 20

tests/test_while_loop.py:514: AssertionError
----------------------------- Captured stdout call -----------------------------
stop_gradient_perturb_val (False, False, False, (False, True))
=========================== short test summary info ============================
FAILED tests/test_while_loop.py::test_speed_buffer_while[True] - assert 137.86184678802965 &lt; 20
FAILED tests/test_while_loop.py::test_speed_buffer_while[False] - assert 130.49504766898463 &lt; 20
============= 2 failed, 451 passed, 1 skipped in 570.26s (0:09:30) =============</pre>
