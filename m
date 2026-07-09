From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: replace `cudatookit`, enable structuredAttrs
Date: Thu, 09 Jul 2026 22:29:31 +0000
Message-ID: <540127.c4930121794@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127#issuecomment-4930121794
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540127`
Commit: `32a5e64e60e7a0fb7ab34b023e2acf612a4413d9`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- python313Packages.kserve
- python313Packages.torchrl
- python313Packages.vllm

  :x: 30 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- heretic (python314Packages.heretic-llm)
- open-webui
- python313Packages.cltk
- python313Packages.crawl4ai
- python313Packages.daft
- python313Packages.docling-ibm-models
- python313Packages.heretic-llm
- python313Packages.langchain-huggingface
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.sentence-transformers
- python313Packages.txtai
- python313Packages.unstructured-inference
- python314Packages.cltk
- python314Packages.crawl4ai
- python314Packages.daft
- python314Packages.docling-ibm-models
- python314Packages.langchain-huggingface
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.sentence-transformers
- python314Packages.txtai
- python314Packages.unstructured-inference
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim

  :white_check_mark: 35 packages built:

- exo
- libretranslate (python314Packages.libretranslate)
- obliteratus
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.compressed-tensors
- python313Packages.k-diffusion
- python313Packages.libretranslate
- python313Packages.lm-eval
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.compressed-tensors
- python314Packages.k-diffusion
- python314Packages.lm-eval
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- ramalama

---

heretic
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built heretic_llm-1.2.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/heretic_llm-1.2.0...OK
Repacking wheel as ./heretic_llm-1.2.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heretic_llm-1.2.0-py3-none-any.whl
  - rich~=14.1 not satisfied by version 15.0.0</pre>
