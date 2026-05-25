From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.vllm: mark insecure
Date: Mon, 25 May 2026 00:40:30 +0000
Message-ID: <523800.c4530706459@nixpkgs.nixlore.dev>
In-Reply-To: <523800@nixpkgs.nixlore.dev>
References: <523800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523800#issuecomment-4530706459
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523800`
Commit: `922a266c81026c60ece873aea7db14f230677ec1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist

  :white_check_mark: 6 packages built:

- python313Packages.opentelemetry-semantic-conventions-ai
- python313Packages.opentelemetry-semantic-conventions-ai.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.opentelemetry-semantic-conventions-ai
- python314Packages.opentelemetry-semantic-conventions-ai.dist

---

Error logs: `x86_64-linux`

python313Packages.kserve
<pre>adding &#x27;kserve/utils/__init__.py&#x27;
adding &#x27;kserve/utils/inference_client_factory.py&#x27;
adding &#x27;kserve/utils/numpy_codec.py&#x27;
adding &#x27;kserve/utils/utils.py&#x27;
adding &#x27;kserve-0.18.0.dist-info/METADATA&#x27;
adding &#x27;kserve-0.18.0.dist-info/WHEEL&#x27;
adding &#x27;kserve-0.18.0.dist-info/top_level.txt&#x27;
adding &#x27;kserve-0.18.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kserve-0.18.0-py3-none-any.whl
Finished creating a wheel...
/build/source/python/kserve/dist /build/source/python/kserve
Unpacking to: unpacked/kserve-0.18.0...OK
Repacking wheel as ./kserve-0.18.0-py3-none-any.whl...OK
/build/source/python/kserve
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kserve-0.18.0-py3-none-any.whl
  - pyasn not installed</pre>

python313Packages.torchrl
<pre>adding &#x27;torchrl/weight_update/utils.py&#x27;
adding &#x27;torchrl/weight_update/weight_sync_schemes.py&#x27;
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
buildPhase completed in 41 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.11.1-cp313-cp313-linux_x86_64.whl
  - tensordict&lt;0.12.0,&gt;=0.11.0 not satisfied by version 0.12.3</pre>
