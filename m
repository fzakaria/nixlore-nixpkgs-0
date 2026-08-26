From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.accelerate: replace `cudatookit`, enable structuredAttrs
Date: Wed, 26 Aug 2026 14:22:42 +0000
Message-ID: <540127.c5426738446@nixpkgs.nixlore.dev>
In-Reply-To: <540127@nixpkgs.nixlore.dev>
References: <540127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540127#issuecomment-5426738446
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 540127`
Commit: `f6c38a25a1f703bf371c2fe204e6e0c518bbbcbb`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 10 packages failed to build:

- open-webui
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.translatehtml
- python314Packages.daft
- python314Packages.langchain-huggingface

  :white_check_mark: 75 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- paperless-ngx
- python313Packages.accelerate
- python313Packages.compressed-tensors
- python313Packages.daft
- python313Packages.deepspeed
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.kserve
- python313Packages.langchain-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.torchrl
- python313Packages.trl
- python313Packages.txtai
- python313Packages.unsloth
- python313Packages.unsloth-zoo
- python313Packages.unstructured-inference
- python313Packages.vllm
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.deepspeed
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.txtai
- python314Packages.unstructured-inference
- ramalama
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim
- vllm

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 2 packages failed to build:

- python313Packages.deepspeed
- python314Packages.deepspeed

  :white_check_mark: 72 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- docling-serve
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.daft
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-serve
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.smolagents
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.txtai
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.daft
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.smolagents
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.txtai
- ramalama

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- exo

  :x: 6 packages failed to build:

- python313Packages.daft
- python313Packages.deepspeed
- python313Packages.smolagents
- python314Packages.daft
- python314Packages.deepspeed
- python314Packages.smolagents

  :white_check_mark: 68 packages built:

- aider-chat-full
- aider-chat-with-help
- docling
- heretic
- libretranslate
- obliteratus
- open-webui
- paperless-ngx
- python313Packages.accelerate
- python313Packages.argos-translate-files
- python313Packages.argostranslate
- python313Packages.cltk
- python313Packages.compressed-tensors
- python313Packages.docling
- python313Packages.docling-ibm-models
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.heretic-llm
- python313Packages.k-diffusion
- python313Packages.langchain-huggingface
- python313Packages.libretranslate
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-readers-docling
- python313Packages.llm-sentence-transformers
- python313Packages.lm-eval
- python313Packages.manifest-ml
- python313Packages.mlx-lm
- python313Packages.mlx-vlm
- python313Packages.peacasso
- python313Packages.peft
- python313Packages.sentence-transformers
- python313Packages.stanza
- python313Packages.translatehtml
- python313Packages.trl
- python313Packages.unstructured-inference
- python314Packages.accelerate
- python314Packages.argos-translate-files
- python314Packages.argostranslate
- python314Packages.cltk
- python314Packages.compressed-tensors
- python314Packages.docling
- python314Packages.docling-ibm-models
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.heretic-llm
- python314Packages.k-diffusion
- python314Packages.langchain-huggingface
- python314Packages.libretranslate
- python314Packages.llama-index-embeddings-huggingface
- python314Packages.llama-index-readers-docling
- python314Packages.llm-sentence-transformers
- python314Packages.lm-eval
- python314Packages.manifest-ml
- python314Packages.mlx-lm
- python314Packages.mlx-vlm
- python314Packages.peacasso
- python314Packages.peft
- python314Packages.sentence-transformers
- python314Packages.stanza
- python314Packages.translatehtml
- python314Packages.trl
- python314Packages.unstructured-inference
- ramalama
- unstructured-api
- vectorcode
- vimPlugins.vectorcode-nvim

---

python313Packages.deepspeed
<pre>ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
= 9 failed, 1060 passed, 1627 skipped, 2 xfailed, 646 warnings, 48 errors in 589.22s (0:09:49) =</pre>

python314Packages.deepspeed
<pre>ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_cpu_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/adam/test_hybrid_adam.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
ERROR tests/unit/ops/lion/test_cpu_lion.py - KeyError: &#x27;vendor_id_raw&#x27;
= 9 failed, 1060 passed, 1627 skipped, 2 xfailed, 640 warnings, 48 errors in 600.41s (0:10:00) =</pre>

---

python313Packages.deepspeed
<pre>Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Using checkPhaseThreadLimitHook
Running phase: unpackPhase
unpacking source archive /nix/store/wg3156pnh8gwak7m55skgxk5yv6aczni-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/version.txt&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke get_requires_for_build_wheel</pre>
