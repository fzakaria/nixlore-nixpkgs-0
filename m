From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyperpyyaml: fix compatibility with ruamel-yaml 0.19
Date: Sun, 05 Apr 2026 22:32:58 +0000
Message-ID: <507090.c4189640584@nixpkgs.nixlore.dev>
In-Reply-To: <507090@nixpkgs.nixlore.dev>
References: <507090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507090#issuecomment-4189640584
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507090`
Commit: `20016bf0aff6bbf630c44988bf235d44f4405cc0`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

  :white_check_mark: 8 packages built:

- python313Packages.hyperpyyaml
- python313Packages.hyperpyyaml.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python314Packages.hyperpyyaml
- python314Packages.hyperpyyaml.dist
- python314Packages.speechbrain
- python314Packages.speechbrain.dist

---

Error logs: `x86_64-linux`

python313Packages.pyannote-audio
<pre>Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 4.0.3
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyannote_audio-4.0.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyannote_audio-4.0.3...OK
Repacking wheel as ./pyannote_audio-4.0.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyannote_audio-4.0.3-py3-none-any.whl
  - torch==2.8.0 not satisfied by version 2.11.0
  - torchcodec==0.7.0 not satisfied by version 0.11.0a0</pre>
