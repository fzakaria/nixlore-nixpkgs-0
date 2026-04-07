From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchaudio: fix darwin build
Date: Tue, 07 Apr 2026 08:41:12 +0000
Message-ID: <507113.c4197682506@nixpkgs.nixlore.dev>
In-Reply-To: <507113@nixpkgs.nixlore.dev>
References: <507113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507113#issuecomment-4197682506
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507113`
Commit: `5e59f370c89b5a0603596a9701dd60b224954b89`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)

  :white_check_mark: 38 packages built:

- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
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
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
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
- python314Packages.whisperx
- python314Packages.whisperx.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `x86_64-darwin`

  :white_check_mark: 24 packages built:

- python313Packages.encodec
- python313Packages.encodec.dist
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
- python314Packages.encodec
- python314Packages.encodec.dist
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

---
### `aarch64-darwin`

  :white_check_mark: 36 packages built:

- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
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
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.encodec
- python314Packages.encodec.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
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
- python314Packages.whisperx
- python314Packages.whisperx.dist
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/jldwaqq2p69ms46wpf74aw5rllnhwz6j-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=64&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
