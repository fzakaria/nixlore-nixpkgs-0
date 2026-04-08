From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cupy: drop dependency on cudnn
Date: Wed, 08 Apr 2026 07:49:49 +0000
Message-ID: <507780.c4204656308@nixpkgs.nixlore.dev>
In-Reply-To: <507780@nixpkgs.nixlore.dev>
References: <507780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507780#issuecomment-4204656308
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507780 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `3c03adedfb19bbe1e911dd20086c54f41f24ad69`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- tebreak
- tebreak.dist

  :x: 2 packages failed to build:

- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 58 packages built:

- alpaca
- backgroundremover
- backgroundremover.dist
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- nixpkgs-manual
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.anndata
- python313Packages.anndata.dist
- python313Packages.array-api-compat
- python313Packages.array-api-compat.dist
- python313Packages.cupy
- python313Packages.cupy.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.pymatting
- python313Packages.pymatting.dist
- python313Packages.rembg
- python313Packages.rembg.dist
- python313Packages.scanpy
- python313Packages.scanpy.dist
- python313Packages.scikit-bio
- python313Packages.scikit-bio.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.anndata
- python314Packages.anndata.dist
- python314Packages.array-api-compat
- python314Packages.array-api-compat.dist
- python314Packages.cupy
- python314Packages.cupy.dist
- python314Packages.pymatting
- python314Packages.pymatting.dist
- python314Packages.rembg
- python314Packages.rembg.dist
- python314Packages.scanpy
- python314Packages.scanpy.dist
- python314Packages.scikit-bio
- python314Packages.scikit-bio.dist
- rembg
- rembg.dist

---

Error logs: `x86_64-linux`

python313Packages.torchrl
<pre>adding &#x27;torchrl/weight_update/weight_sync_schemes.py&#x27;
adding &#x27;torchrl/weight_update/llm/__init__.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_double_buffer.py&#x27;
adding &#x27;torchrl/weight_update/llm/vllm_nccl.py&#x27;
adding &#x27;torchrl-0.11.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;torchrl-0.11.1.dist-info/METADATA&#x27;
adding &#x27;torchrl-0.11.1.dist-info/WHEEL&#x27;
adding &#x27;torchrl-0.11.1.dist-info/entry_points.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/top_level.txt&#x27;
adding &#x27;torchrl-0.11.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 35 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
  - tensordict&lt;0.12.0,&gt;=0.11.0 not satisfied by version 0.12.0</pre>
