From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.orbax-checkpoint: 0.11.39 -> 0.11.40
Date: Thu, 21 May 2026 16:23:59 +0000
Message-ID: <522417.c4510326006@nixpkgs.nixlore.dev>
In-Reply-To: <522417@nixpkgs.nixlore.dev>
References: <522417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522417#issuecomment-4510326006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522417`
Commit: `46c035a08ddbe2f6511550410bb18e706c41b513`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.clu
- python313Packages.dm-sonnet
- python313Packages.lerobot
- python313Packages.multiscale-spatial-image
- python313Packages.ngff-zarr
- python313Packages.nutpie
- python313Packages.torchrl
- python314Packages.multiscale-spatial-image
- python314Packages.ngff-zarr

  :white_check_mark: 34 packages built:

- frigate
- minari (python313Packages.minari)
- python313Packages.ale-py
- python313Packages.bambi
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
- python313Packages.mtcnn
- python313Packages.numpyro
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
- python313Packages.tensorstore
- python313Packages.tianshou
- python313Packages.vmas
- python313Packages.vqgan-jax
- python313Packages.waymax
- python314Packages.orbax-checkpoint
- python314Packages.tensorstore

---

python313Packages.lerobot
<pre>adding &#x27;lerobot/utils/visualization_utils.py&#x27;
adding &#x27;lerobot-0.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;lerobot-0.5.0.dist-info/METADATA&#x27;
adding &#x27;lerobot-0.5.0.dist-info/WHEEL&#x27;
adding &#x27;lerobot-0.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;lerobot-0.5.0.dist-info/top_level.txt&#x27;
adding &#x27;lerobot-0.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built lerobot-0.5.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/lerobot-0.5.0...OK
Repacking wheel as ./lerobot-0.5.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for lerobot-0.5.0-py3-none-any.whl
  - packaging&lt;26.0,&gt;=24.2 not satisfied by version 26.1</pre>
