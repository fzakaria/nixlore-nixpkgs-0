From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.sentencepiece: fix segfault on import for darwin
Date: Sun, 14 Dec 2025 05:28:53 +0000
Message-ID: <470582.c3650248606@nixpkgs.nixlore.dev>
In-Reply-To: <470582@nixpkgs.nixlore.dev>
References: <470582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470582#issuecomment-3650248606
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470582`
Commit: `9b2a5d795e953d366e80579ff272a99196ce1840`

---
### `aarch64-darwin`

  :x: 12 packages failed to build:

- python312Packages.deepsearch-glm
- python312Packages.deepsearch-glm.dist
- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.torchtune
- python312Packages.torchtune.dist
- python313Packages.deepsearch-glm
- python313Packages.deepsearch-glm.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist

  :white_check_mark: 113 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- moshi
- python312Packages.argos-translate-files
- python312Packages.argos-translate-files.dist
- python312Packages.argostranslate
- python312Packages.argostranslate.dist
- python312Packages.bpemb
- python312Packages.bpemb.dist
- python312Packages.gguf
- python312Packages.gguf.dist
- python312Packages.gliner
- python312Packages.gliner.dist
- python312Packages.langchain-huggingface
- python312Packages.langchain-huggingface.dist
- python312Packages.libretranslate
- python312Packages.libretranslate.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llm-sentence-transformers
- python312Packages.llm-sentence-transformers.dist
- python312Packages.manifest-ml
- python312Packages.manifest-ml.dist
- python312Packages.mistral-common
- python312Packages.mistral-common.dist
- python312Packages.mlx-lm
- python312Packages.mlx-lm.dist
- python312Packages.mlx-vlm
- python312Packages.mlx-vlm.dist
- python312Packages.open-clip-torch
- python312Packages.open-clip-torch.dist
- python312Packages.optimum
- python312Packages.optimum-onnx
- python312Packages.optimum-onnx.dist
- python312Packages.optimum.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-tokenizers
- python312Packages.pytorch-tokenizers.dist
- python312Packages.sentence-transformers
- python312Packages.sentence-transformers.dist
- python312Packages.sentencepiece
- python312Packages.sentencepiece.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.translatehtml
- python312Packages.translatehtml.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python312Packages.xgrammar
- python312Packages.xgrammar.dist
- python313Packages.argos-translate-files
- python313Packages.argos-translate-files.dist
- python313Packages.argostranslate
- python313Packages.argostranslate.dist
- python313Packages.bpemb
- python313Packages.bpemb.dist
- python313Packages.gguf
- python313Packages.gguf.dist
- python313Packages.gliner
- python313Packages.gliner.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.mlx-lm
- python313Packages.mlx-lm.dist
- python313Packages.mlx-vlm
- python313Packages.mlx-vlm.dist
- python313Packages.open-clip-torch
- python313Packages.open-clip-torch.dist
- python313Packages.optimum
- python313Packages.optimum-onnx
- python313Packages.optimum-onnx.dist
- python313Packages.optimum.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-tokenizers
- python313Packages.pytorch-tokenizers.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.sentencepiece
- python313Packages.sentencepiece.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.translatehtml
- python313Packages.translatehtml.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python313Packages.xgrammar
- python313Packages.xgrammar.dist
- ramalama
- ramalama.dist
- rclip
- rclip.dist
- sentencepiece
- sentencepiece.bin
- sentencepiece.dev
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

python312Packages.deepsearch-glm
<pre>                             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/c7hbfppsi8w7yfgfby11sim8va096d19-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_in_process/_in_process.py&quot;, line 280, in build_wheel
    return _build_backend().build_wheel(
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gk938pafrb3gmn7g3sj5vrh2c2pdyf72-python3.12-poetry-core-2.2.1/lib/python3.12/site-packages/poetry/core/masonry/api.py&quot;, line 58, in build_wheel
    return WheelBuilder.make_in(
           ^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/gk938pafrb3gmn7g3sj5vrh2c2pdyf72-python3.12-poetry-core-2.2.1/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
  File &quot;/nix/store/gk938pafrb3gmn7g3sj5vrh2c2pdyf72-python3.12-poetry-core-2.2.1/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
  File &quot;/nix/store/gk938pafrb3gmn7g3sj5vrh2c2pdyf72-python3.12-poetry-core-2.2.1/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
  File &quot;/nix/store/gk938pafrb3gmn7g3sj5vrh2c2pdyf72-python3.12-poetry-core-2.2.1/lib/python3.12/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/subprocess.py&quot;, line 413, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/bin/python3.12&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python313Packages.deepsearch-glm
<pre>        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/hjl7iq2zs3lgikr56ylk6r8ycdh9c5c4-python3.13-poetry-core-2.2.1/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 95, in make_in
    wb.build(target_dir=directory)
    ~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hjl7iq2zs3lgikr56ylk6r8ycdh9c5c4-python3.13-poetry-core-2.2.1/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 134, in build
    self._build(zip_file)
    ~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/hjl7iq2zs3lgikr56ylk6r8ycdh9c5c4-python3.13-poetry-core-2.2.1/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 183, in _build
    self._run_build_script(self._package.build_script)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/hjl7iq2zs3lgikr56ylk6r8ycdh9c5c4-python3.13-poetry-core-2.2.1/lib/python3.13/site-packages/poetry/core/masonry/builders/wheel.py&quot;, line 304, in _run_build_script
    subprocess.check_call([self.executable.as_posix(), build_script])
    ~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/bin/python3.13&#x27;, &#x27;build.py&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
