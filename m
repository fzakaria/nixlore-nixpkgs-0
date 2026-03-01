From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.timm: 1.0.24 -> 1.0.25
Date: Sun, 01 Mar 2026 17:38:40 +0000
Message-ID: <493480.c3980584102@nixpkgs.nixlore.dev>
In-Reply-To: <493480@nixpkgs.nixlore.dev>
References: <493480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493480#issuecomment-3980584102
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 493480`
Commit: `d679adfdee2097ee919e222667ac39e3bcd880bc`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

  :white_check_mark: 14 packages built:

- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.timm
- python313Packages.timm.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.timm
- python314Packages.timm.dist
- rclip
- rclip.dist

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.txtai
- python314Packages.txtai.dist

  :white_check_mark: 14 packages built:

- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.timm
- python313Packages.timm.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.timm
- python314Packages.timm.dist
- rclip
- rclip.dist

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

  :white_check_mark: 14 packages built:

- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.timm
- python313Packages.timm.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.timm
- python314Packages.timm.dist
- rclip
- rclip.dist

---
### `aarch64-darwin`

  :x: 5 packages failed to build:

- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

  :white_check_mark: 14 packages built:

- python313Packages.effdet
- python313Packages.effdet.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.timm
- python313Packages.timm.dist
- python314Packages.effdet
- python314Packages.effdet.dist
- python314Packages.open-clip-torch
- python314Packages.open-clip-torch.dist
- python314Packages.timm
- python314Packages.timm.dist
- rclip
- rclip.dist

---

Error logs: `x86_64-linux`

python313Packages.unstructured-inference
<pre>adding &#x27;unstructured_inference/models/base.py&#x27;
adding &#x27;unstructured_inference/models/detectron2onnx.py&#x27;
adding &#x27;unstructured_inference/models/eval.py&#x27;
adding &#x27;unstructured_inference/models/table_postprocess.py&#x27;
adding &#x27;unstructured_inference/models/tables.py&#x27;
adding &#x27;unstructured_inference/models/unstructuredmodel.py&#x27;
adding &#x27;unstructured_inference/models/yolox.py&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/METADATA&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/WHEEL&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/top_level.txt&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built unstructured_inference-1.1.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured_inference-1.1.7-py3-none-any.whl
  - opencv-python&gt;=4.13.0.90 not satisfied by version 4.13.0</pre>

---

Error logs: `aarch64-darwin`

python313Packages.unstructured-inference
<pre>adding &#x27;unstructured_inference/models/__init__.py&#x27;
adding &#x27;unstructured_inference/models/base.py&#x27;
adding &#x27;unstructured_inference/models/detectron2onnx.py&#x27;
adding &#x27;unstructured_inference/models/eval.py&#x27;
adding &#x27;unstructured_inference/models/table_postprocess.py&#x27;
adding &#x27;unstructured_inference/models/tables.py&#x27;
adding &#x27;unstructured_inference/models/unstructuredmodel.py&#x27;
adding &#x27;unstructured_inference/models/yolox.py&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/METADATA&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/WHEEL&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/top_level.txt&#x27;
adding &#x27;unstructured_inference-1.1.7.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built unstructured_inference-1.1.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured_inference-1.1.7-py3-none-any.whl
  - opencv-python&gt;=4.13.0.90 not satisfied by version 4.13.0</pre>
