From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.accelerate: link transformers into test code on Darwin
Date: Tue, 03 Mar 2026 02:11:37 +0000
Message-ID: <496019.c3988171057@nixpkgs.nixlore.dev>
In-Reply-To: <496019@nixpkgs.nixlore.dev>
References: <496019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496019#issuecomment-3988171057
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496019`
Commit: `8a47eb6951478895d6a461b669d060506cffb622`

---
### `aarch64-darwin`

  :x: 19 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- openllm
- openllm.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.unstructured-inference
- python314Packages.unstructured-inference.dist
- unstructured-api

  :white_check_mark: 77 packages built:

- exo
- exo.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- python314Packages.accelerate
- python314Packages.accelerate.dist
- python314Packages.docling-ibm-models
- python314Packages.docling-ibm-models.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.lm-eval
- python314Packages.lm-eval.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mlx-lm
- python314Packages.mlx-lm.dist
- python314Packages.mlx-vlm
- python314Packages.mlx-vlm.dist
- python314Packages.peacasso
- python314Packages.peacasso.dist
- python314Packages.peft
- python314Packages.peft.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.stanza
- python314Packages.stanza.dist
- python314Packages.trl
- python314Packages.trl.dist
- python314Packages.xgrammar
- python314Packages.xgrammar.dist
- ramalama
- ramalama.dist
- tts
- tts.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python313Packages.langchain-huggingface
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_huggingface-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/214ad9dd0czpa87n24byb6asq3/source/libs/partners/huggingface/dist /nix/var/nix/b/214ad9dd0czpa87n24byb6asq3/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/214ad9dd0czpa87n24byb6asq3/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>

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
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built unstructured_inference-1.1.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for unstructured_inference-1.1.7-py3-none-any.whl
  - opencv-python&gt;=4.13.0.90 not satisfied by version 4.13.0</pre>

python314Packages.langchain-huggingface
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_huggingface-1.2.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/b/3g3xmd6nx3ihi3idbb21j0sbg4/source/libs/partners/huggingface/dist /nix/var/nix/b/3g3xmd6nx3ihi3idbb21j0sbg4/source/libs/partners/huggingface
Unpacking to: unpacked/langchain_huggingface-1.2.0...OK
Repacking wheel as ./langchain_huggingface-1.2.0-py3-none-any.whl...OK
/nix/var/nix/b/3g3xmd6nx3ihi3idbb21j0sbg4/source/libs/partners/huggingface
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_huggingface-1.2.0-py3-none-any.whl
  - huggingface-hub&lt;1.0.0,&gt;=0.33.4 not satisfied by version 1.4.1</pre>
