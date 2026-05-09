From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jsonargparse: 4.47.0 -> 4.48.0
Date: Sat, 09 May 2026 06:49:12 +0000
Message-ID: <513992.c4411770334@nixpkgs.nixlore.dev>
In-Reply-To: <513992@nixpkgs.nixlore.dev>
References: <513992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513992#issuecomment-4411770334
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513992`
Commit: `c3de60a1234f59ed96449ab0e0678d2cd46e0e52`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 106 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- calibre
- convertx
- open-webui
- open-webui.dist
- piper-tts
- piper-tts.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.fastmri
- python313Packages.fastmri.dist
- python313Packages.finetuning-scheduler
- python313Packages.finetuning-scheduler.dist
- python313Packages.gluonts
- python313Packages.gluonts.dist
- python313Packages.jsonargparse
- python313Packages.jsonargparse.dist
- python313Packages.langchain-huggingface
- python313Packages.langchain-huggingface.dist
- python313Packages.lightning
- python313Packages.lightning-utilities
- python313Packages.lightning-utilities.dist
- python313Packages.lightning.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llm-sentence-transformers
- python313Packages.llm-sentence-transformers.dist
- python313Packages.manifest-ml
- python313Packages.manifest-ml.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-lightning
- python313Packages.pytorch-lightning.dist
- python313Packages.sentence-transformers
- python313Packages.sentence-transformers.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchmetrics
- python313Packages.torchmetrics.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.fastmri
- python314Packages.fastmri.dist
- python314Packages.finetuning-scheduler
- python314Packages.finetuning-scheduler.dist
- python314Packages.jsonargparse
- python314Packages.jsonargparse.dist
- python314Packages.langchain-huggingface
- python314Packages.langchain-huggingface.dist
- python314Packages.lightning
- python314Packages.lightning-utilities
- python314Packages.lightning-utilities.dist
- python314Packages.lightning.dist
- python314Packages.llm-sentence-transformers
- python314Packages.llm-sentence-transformers.dist
- python314Packages.manifest-ml
- python314Packages.manifest-ml.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pytorch-lightning
- python314Packages.pytorch-lightning.dist
- python314Packages.sentence-transformers
- python314Packages.sentence-transformers.dist
- python314Packages.speechbrain
- python314Packages.speechbrain.dist
- python314Packages.torch-audiomentations
- python314Packages.torch-audiomentations.dist
- python314Packages.torch-pitch-shift
- python314Packages.torch-pitch-shift.dist
- python314Packages.torchaudio
- python314Packages.torchaudio.dist
- python314Packages.torchcrepe
- python314Packages.torchcrepe.dist
- python314Packages.torchmetrics
- python314Packages.torchmetrics.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- tts
- tts.dist
- unbook
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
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
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=24&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
