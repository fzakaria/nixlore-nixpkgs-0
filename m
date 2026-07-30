From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.keras: 3.15.0 -> 3.15.1
Date: Thu, 30 Jul 2026 08:22:21 +0000
Message-ID: <547210.c5128391607@nixpkgs.nixlore.dev>
In-Reply-To: <547210@nixpkgs.nixlore.dev>
References: <547210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547210#issuecomment-5128391607
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 547210`
Commit: `2bed292047fd2ea50100707c44aae63d7ea13dc8`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 26 packages failed to build:

- python313Packages.ale-py
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.clu
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tianshou
- python313Packages.vmas

  :white_check_mark: 11 packages built:

- frigate
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.keras
- python313Packages.mtcnn
- python313Packages.tensorflow-probability
- python313Packages.vqgan-jax
- python313Packages.waymax

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- python313Packages.torchrl

  :x: 24 packages failed to build:

- python313Packages.ale-py
- python313Packages.ax-platform
- python313Packages.bambi
- python313Packages.botorch
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.lerobot
- python313Packages.minari
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.optuna-dashboard
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.syne-tune
- python313Packages.tianshou
- python313Packages.vmas

  :white_check_mark: 11 packages built:

- frigate
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.keras
- python313Packages.mtcnn
- python313Packages.tensorflow-probability
- python313Packages.vqgan-jax
- python313Packages.waymax

---

python313Packages.pytensor
<pre>adding &#x27;pytensor/xtensor/rewriting/math.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/reduction.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/shape.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/utils.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/vectorization.py&#x27;
adding &#x27;pytensor-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/METADATA&#x27;
adding &#x27;pytensor-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;pytensor-3.1.3.dist-info/entry_points.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pytensor-3.1.3-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytensor-3.1.3-cp313-cp313-linux_x86_64.whl
  - numba&lt;=0.65.1,&gt;=0.58 not satisfied by version 0.66.0</pre>

python313Packages.retinaface
<pre>Traceback (most recent call last):
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hwxyyva16ymysk5i1jwpx307gdlimiqm-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for retinaface</pre>

---

python313Packages.pytensor
<pre>adding &#x27;pytensor/xtensor/rewriting/indexing.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/math.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/reduction.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/shape.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/utils.py&#x27;
adding &#x27;pytensor/xtensor/rewriting/vectorization.py&#x27;
adding &#x27;pytensor-3.1.3.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/METADATA&#x27;
adding &#x27;pytensor-3.1.3.dist-info/WHEEL&#x27;
adding &#x27;pytensor-3.1.3.dist-info/entry_points.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/top_level.txt&#x27;
adding &#x27;pytensor-3.1.3.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built pytensor-3.1.3-cp313-cp313-linux_aarch64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytensor-3.1.3-cp313-cp313-linux_aarch64.whl
  - numba&lt;=0.65.1,&gt;=0.58 not satisfied by version 0.66.0</pre>

python313Packages.retinaface
<pre>Traceback (most recent call last):
  File &quot;/nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 407, in from_name
    return next(iter(cls.discover(name=name)))
StopIteration

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    from importlib.metadata import version; import sys; print(version(sys.argv[1]))
                                                              ~~~~~~~^^^^^^^^^^^^^
  File &quot;/nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 987, in version
    return distribution(distribution_name).version
           ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 960, in distribution
    return Distribution.from_name(distribution_name)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/vw3dn0k4igsk4gvddknhg5c3na3ypbh4-python3-3.13.14/lib/python3.13/importlib/metadata/__init__.py&quot;, line 409, in from_name
    raise PackageNotFoundError(name)
importlib.metadata.PackageNotFoundError: No package metadata was found for retinaface</pre>
