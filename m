From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hyperpyyaml: fix compatibility with ruamel-yaml 0.19
Date: Sun, 05 Apr 2026 23:31:03 +0000
Message-ID: <507090.c4189721143@nixpkgs.nixlore.dev>
In-Reply-To: <507090@nixpkgs.nixlore.dev>
References: <507090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507090#issuecomment-4189721143
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507090`
Commit: `f884062400ede84915c3ece634841919e8ac7ec3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.whisperx
- python314Packages.whisperx.dist

  :white_check_mark: 14 packages built:

- python313Packages.hyperpyyaml
- python313Packages.hyperpyyaml.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python314Packages.hyperpyyaml
- python314Packages.hyperpyyaml.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.speechbrain
- python314Packages.speechbrain.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

whisperx
<pre>adding &#x27;whisperx/vads/vad.py&#x27;
adding &#x27;whisperx-3.8.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;whisperx-3.8.1.dist-info/METADATA&#x27;
adding &#x27;whisperx-3.8.1.dist-info/WHEEL&#x27;
adding &#x27;whisperx-3.8.1.dist-info/entry_points.txt&#x27;
adding &#x27;whisperx-3.8.1.dist-info/top_level.txt&#x27;
adding &#x27;whisperx-3.8.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built whisperx-3.8.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.8.1...OK
Repacking wheel as ./whisperx-3.8.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.8.1-py3-none-any.whl
  - huggingface-hub&lt;1.0.0 not satisfied by version 1.5.0</pre>
