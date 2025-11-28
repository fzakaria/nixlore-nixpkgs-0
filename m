From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: 1.11.0 -> 1.12.0
Date: Fri, 28 Nov 2025 20:37:50 +0000
Message-ID: <466028.c3590386923@nixpkgs.nixlore.dev>
In-Reply-To: <466028@nixpkgs.nixlore.dev>
References: <466028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466028#issuecomment-3590386923
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 466028`
Commit: `3f7c9896de777571d9ab41c05d148c0b167203b3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.docling-ibm-models
- python312Packages.docling-ibm-models.dist
- python313Packages.docling-ibm-models
- python313Packages.docling-ibm-models.dist

  :white_check_mark: 104 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- open-webui
- open-webui.dist
- python312Packages.accelerate
- python312Packages.accelerate.dist
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.lm-eval
- python312Packages.lm-eval.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.peacasso
- python312Packages.peacasso.dist
- python312Packages.peft
- python312Packages.peft.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.stanza
- python312Packages.stanza.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.trl
- python312Packages.trl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.unsloth
- python312Packages.unsloth-zoo
- python312Packages.unsloth-zoo.dist
- python312Packages.unsloth.dist
- python312Packages.unstructured-inference
- python312Packages.unstructured-inference.dist
- python313Packages.accelerate
- python313Packages.accelerate.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.lm-eval
- python313Packages.lm-eval.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.peacasso
- python313Packages.peacasso.dist
- python313Packages.peft
- python313Packages.peft.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.stanza
- python313Packages.stanza.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- python313Packages.trl
- python313Packages.trl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unsloth-zoo.dist
- python313Packages.unsloth.dist
- python313Packages.unstructured-inference
- python313Packages.unstructured-inference.dist
- tts
- tts.dist
- unstructured-api
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `x86_64-linux`

python312Packages.docling-ibm-models
<pre>adding &#x27;docling_ibm_models/tableformer/utils/mem_monitor.py&#x27;
adding &#x27;docling_ibm_models/tableformer/utils/utils.py&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/METADATA&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/WHEEL&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/top_level.txt&#x27;
adding &#x27;docling_ibm_models-3.9.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built docling_ibm_models-3.9.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/docling_ibm_models-3.9.1...OK
Repacking wheel as ./docling_ibm_models-3.9.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for docling_ibm_models-3.9.1-py3-none-any.whl
  - pillow&lt;12.0.0,&gt;=10.0.0 not satisfied by version 12.0.0</pre>
