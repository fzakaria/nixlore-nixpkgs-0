From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.soxr: 1.0.0 -> 1.1.0
Date: Sun, 03 May 2026 12:36:16 +0000
Message-ID: <516086.c4366183329@nixpkgs.nixlore.dev>
In-Reply-To: <516086@nixpkgs.nixlore.dev>
References: <516086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516086#issuecomment-4366183329
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 516086`
Commit: `e8ab5cf41f2e966fd717050012f0ce2281bde244`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 114 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- calibre
- convertx
- exo
- exo.dist
- frigate
- music-assistant
- music-assistant.dist
- open-webui
- open-webui.dist
- pianotrans
- pianotrans.dist
- piper-tts
- piper-tts.dist
- pitivi
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.librosa
- python313Packages.librosa.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.mistral-common
- python313Packages.mistral-common.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.piano-transcription-inference
- python313Packages.piano-transcription-inference.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.soxr
- python313Packages.soxr.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.tinygrad
- python313Packages.tinygrad.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchlibrosa
- python313Packages.torchlibrosa.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.beetcamp
- python314Packages.beetcamp.dist
- python314Packages.beets
- python314Packages.beets.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.librosa
- python314Packages.librosa.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.mistral-common
- python314Packages.mistral-common.dist
- python314Packages.mlcroissant
- python314Packages.mlcroissant.dist
- python314Packages.piano-transcription-inference
- python314Packages.piano-transcription-inference.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.soxr
- python314Packages.soxr.dist
- python314Packages.tinygrad
- python314Packages.tinygrad.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchlibrosa
- python314Packages.torchlibrosa.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- redlist
- redlist.dist
- supergee
- tts
- tts.dist
- unbook
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- voicevox
- voicevox-engine
- voicevox-engine.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wyoming-piper
- wyoming-piper.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=10&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
