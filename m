From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.orbax-checkpoint: 0.11.33 -> 0.11.34
Date: Mon, 18 May 2026 01:03:22 +0000
Message-ID: <507799.c4473293345@nixpkgs.nixlore.dev>
In-Reply-To: <507799@nixpkgs.nixlore.dev>
References: <507799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507799#issuecomment-4473293345
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507799`
Commit: `0df0b7b642ef096a64383bdbc8155e85adf11ba7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.bambi
- python313Packages.torchrl

  :white_check_mark: 35 packages built:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.clu
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.dm-sonnet
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.orbax-checkpoint

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.bambi
- python313Packages.torchrl

  :white_check_mark: 33 packages built:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.brax
- python313Packages.cleanlab
- python313Packages.deepface
- python313Packages.distrax
- python313Packages.edward
- python313Packages.evosax
- python313Packages.flax
- python313Packages.flowjax
- python313Packages.gymnasium
- python313Packages.keras
- python313Packages.lerobot
- python313Packages.mtcnn
- python313Packages.numpyro
- python313Packages.nutpie
- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python313Packages.pettingzoo
- python313Packages.pymc
- python313Packages.pytensor
- python313Packages.retinaface
- python313Packages.rlax
- python313Packages.shimmy
- python313Packages.skrl
- python313Packages.stable-baselines3
- python313Packages.tensorflow-probability
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.orbax-checkpoint

---
### `aarch64-darwin`

  :white_check_mark: 3 packages built:

- python313Packages.orbax-checkpoint
- python313Packages.orbax-export
- python314Packages.orbax-checkpoint

---

python313Packages.bambi
<pre>adding &#x27;bambi/terms/utils.py&#x27;
adding &#x27;bambi-0.17.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;bambi-0.17.2.dist-info/METADATA&#x27;
adding &#x27;bambi-0.17.2.dist-info/WHEEL&#x27;
adding &#x27;bambi-0.17.2.dist-info/top_level.txt&#x27;
adding &#x27;bambi-0.17.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built bambi-0.17.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bambi-0.17.2...OK
Repacking wheel as ./bambi-0.17.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bambi-0.17.2-py3-none-any.whl
  - arviz-plots&lt;1,&gt;=0.8.0 not satisfied by version 1.1.0
  - pymc&lt;6,&gt;=5.27.0 not satisfied by version 6.0.0</pre>

---

python313Packages.bambi
<pre>adding &#x27;bambi/terms/response.py&#x27;
adding &#x27;bambi/terms/utils.py&#x27;
adding &#x27;bambi-0.17.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;bambi-0.17.2.dist-info/METADATA&#x27;
adding &#x27;bambi-0.17.2.dist-info/WHEEL&#x27;
adding &#x27;bambi-0.17.2.dist-info/top_level.txt&#x27;
adding &#x27;bambi-0.17.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built bambi-0.17.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bambi-0.17.2...OK
Repacking wheel as ./bambi-0.17.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bambi-0.17.2-py3-none-any.whl
  - arviz-plots&lt;1,&gt;=0.8.0 not satisfied by version 1.1.0
  - pymc&lt;6,&gt;=5.27.0 not satisfied by version 6.0.0</pre>
