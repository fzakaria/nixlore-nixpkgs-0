From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pytorch-lightning: fix hash
Date: Fri, 22 May 2026 08:43:00 +0000
Message-ID: <522413.c4517092998@nixpkgs.nixlore.dev>
In-Reply-To: <522413@nixpkgs.nixlore.dev>
References: <522413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522413#issuecomment-4517092998
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 522413`
Commit: `7d178732c452af9caa1c4b338f5a20db01fb1f9e`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- aider-chat-full
- aider-chat-with-help
- open-webui
- python313Packages.kserve
- python313Packages.torchrl
- vllm (python313Packages.vllm)

  :white_check_mark: 46 packages built:

- calibre
- convertx
- piper-tts
- python313Packages.encodec
- python313Packages.executorch
- python313Packages.fastmri
- python313Packages.finetuning-scheduler
- python313Packages.gluonts
- python313Packages.langchain-huggingface
- python313Packages.lightning
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llm-sentence-transformers
- python313Packages.manifest-ml
- python313Packages.pyannote-audio
- python313Packages.pytorch-lightning
- python313Packages.sentence-transformers
- python313Packages.speechbrain
- python313Packages.torch-audiomentations
- python313Packages.torch-pitch-shift
- python313Packages.torchaudio
- python313Packages.torchcrepe
- python313Packages.txtai
- whisperx (python313Packages.whisperx)
- python314Packages.encodec
- python314Packages.fastmri
- python314Packages.finetuning-scheduler
- python314Packages.langchain-huggingface
- python314Packages.lightning
- python314Packages.llm-sentence-transformers
- python314Packages.manifest-ml
- python314Packages.pyannote-audio
- python314Packages.pytorch-lightning
- python314Packages.sentence-transformers
- python314Packages.speechbrain
- python314Packages.torch-audiomentations
- python314Packages.torch-pitch-shift
- python314Packages.torchaudio
- python314Packages.torchcrepe
- python314Packages.txtai
- python314Packages.whisperx
- tts
- unbook
- vectorcode
- vimPlugins.vectorcode-nvim
- whisper-ctranslate2
- wyoming-piper

---

aider-chat-full
<pre>adding &#x27;aider/website/share/index.md&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/licenses/LICENSE.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/METADATA&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/WHEEL&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/entry_points.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/top_level.txt&#x27;
adding &#x27;aider_chat-0.86.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built aider_chat-0.86.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/aider_chat-0.86.1...OK
Repacking wheel as ./aider_chat-0.86.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for aider_chat-0.86.1-py3-none-any.whl
  - rsa not installed</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/25rr86lli13limp2np2xfqhq0x8lwjgv-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
