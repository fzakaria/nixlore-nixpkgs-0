From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.19 -> 0.11.20
Date: Mon, 28 Jul 2025 20:05:39 +0000
Message-ID: <429169.c3129292441@nixpkgs.nixlore.dev>
In-Reply-To: <429169@nixpkgs.nixlore.dev>
References: <429169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429169#issuecomment-3129292441
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 429169`
Commit: `48039e02fd0cb45538b303829b69d4e7b40382dd`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.brax
- python312Packages.brax.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 50 packages built:

- python312Packages.ale-py
- python312Packages.ale-py.dist
- python312Packages.arviz
- python312Packages.arviz.dist
- python312Packages.bambi
- python312Packages.bambi.dist
- python312Packages.corner
- python312Packages.corner.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.evosax
- python312Packages.evosax.dist
- python312Packages.flax
- python312Packages.flax.dist
- python312Packages.flowjax
- python312Packages.flowjax.dist
- python312Packages.gymnasium
- python312Packages.gymnasium.dist
- python312Packages.minari
- python312Packages.minari.dist
- python312Packages.numpyro
- python312Packages.numpyro.dist
- python312Packages.nutpie
- python312Packages.nutpie.dist
- python312Packages.orbax-checkpoint
- python312Packages.orbax-checkpoint.dist
- python312Packages.pettingzoo
- python312Packages.pettingzoo.dist
- python312Packages.pymc
- python312Packages.pymc.dist
- python312Packages.shimmy
- python312Packages.shimmy.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.stable-baselines3
- python312Packages.stable-baselines3.dist
- python312Packages.tianshou
- python312Packages.tianshou.dist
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
- python313Packages.orbax-checkpoint
- python313Packages.orbax-checkpoint.dist

---

Error logs: `x86_64-linux`

python312Packages.brax
<pre>brax/training/agents/ars/train_test.py::ARSTest::testModelEncoding0
  /nix/store/vykmvfkq865382rhcljdsbbvrx236jcz-python3.12-jax-0.6.2/lib/python3.12/site-packages/jax/_src/numpy/reductions.py:1250: DeprecationWarning: jnp.std: where must be None or a boolean array; got dtype=int32.
    where = check_where("std", where)

brax/mjx/pipeline_test.py::PipelineTest::test_pipeline_init_with_ctrl
brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
  /build/source/brax/mjx/pipeline.py:77: DeprecationWarning: Accessing `contact` directly from `Data` is deprecated. Access it via `data._impl.contact` instead.
    brax_contact = _reformat_contact(sys, data.contact)

brax/mjx/perf_test.py::PerfTest::test_pipeline_ant
brax/mjx/pipeline_test.py::PipelineTest::test_pendulum
  /build/source/brax/mjx/pipeline.py:112: DeprecationWarning: Accessing `ncon` directly from `Data` is deprecated. Access it via `data._impl.ncon` instead.
    if data.ncon > 0:

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED brax/training/agents/sac/checkpoint_test.py::CheckpointTest::test_save_and_load_checkpoint - FileNotFoundError: Metadata file (named _METADATA) does not exist at /build...
FAILED brax/training/agents/ppo/checkpoint_test.py::CheckpointTest::test_save_and_load_checkpoint - FileNotFoundError: [Errno 2] No such file or directory: '/build/absl_testin...
=========== 2 failed, 328 passed, 382 warnings in 220.10s (0:03:40) ============</pre>
