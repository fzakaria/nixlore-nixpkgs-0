From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trimesh: 4.12.1 -> 4.12.2
Date: Tue, 05 May 2026 20:46:14 +0000
Message-ID: <517007.c4382896235@nixpkgs.nixlore.dev>
In-Reply-To: <517007@nixpkgs.nixlore.dev>
References: <517007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517007#issuecomment-4382896235
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517007 --extra-nixpkgs-config '{  }'`
Commit: `1330b160794a58191a9cf6539dbb831d419688f5`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- cura
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.viser
- python313Packages.viser.dist
- python314Packages.viser
- python314Packages.viser.dist

  :white_check_mark: 27 packages built:

- inkscape-extensions.inkstitch
- python313Packages.fslpy
- python313Packages.fslpy.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.manifold3d
- python313Packages.manifold3d.dist
- python313Packages.mujoco-mjx
- python313Packages.mujoco-mjx.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.trimesh
- python313Packages.trimesh.dist
- python313Packages.yourdfpy
- python313Packages.yourdfpy.dist
- python314Packages.fslpy
- python314Packages.fslpy.dist
- python314Packages.manifold3d
- python314Packages.manifold3d.dist
- python314Packages.mujoco-mjx
- python314Packages.mujoco-mjx.dist
- python314Packages.pyrender
- python314Packages.pyrender.dist
- python314Packages.trimesh
- python314Packages.trimesh.dist
- python314Packages.yourdfpy
- python314Packages.yourdfpy.dist

---

Error logs: `x86_64-linux`

python313Packages.brax
<pre>brax/training/agents/apg/train_test.py::APGTest::testNetworkEncoding1
brax/training/agents/apg/train_test.py::APGTest::testNetworkEncoding1
  /nix/store/hxnhm8333c2b0zz1fvhfvb8sc67pn1ck-python3.13-optax-0.2.8/lib/python3.13/site-packages/optax/_src/linear_algebra.py:44: DeprecationWarning: optax.global_norm is deprecated in favor of optax.tree.norm
    warnings.warn(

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
FAILED brax/envs/env_test.py::EnvTest::testSpeed1 - AssertionError: Array(837.4592, dtype=float32) not greater than 990.0
=========== 1 failed, 313 passed, 331 warnings in 1088.85s (0:18:08) ===========</pre>

python313Packages.viser
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/aw54p6zhmy3dgs3jcbv0g4p159im5c8c-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/utils.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
cp: cannot stat &#x27;yarn.lock&#x27;: No such file or directory</pre>
