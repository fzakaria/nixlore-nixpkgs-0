From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytorch-metric-learning: 2.8.1 -> 2.9.0
Date: Sat, 23 Aug 2025 21:48:08 +0000
Message-ID: <435625.c3217432303@nixpkgs.nixlore.dev>
In-Reply-To: <435625@nixpkgs.nixlore.dev>
References: <435625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435625#issuecomment-3217432303
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435625`
Commit: `00c2bcdbdd8c94c4b3a4c46b1b3cdbecca4fbfe3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.whisperx
- python312Packages.whisperx.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)

  :white_check_mark: 10 packages built:

- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pytorch-metric-learning
- python312Packages.pytorch-metric-learning.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pytorch-metric-learning
- python313Packages.pytorch-metric-learning.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

python312Packages.whisperx
<pre>adding 'whisperx/vads/vad.py'
adding 'whisperx-3.4.2.dist-info/licenses/LICENSE'
adding 'whisperx-3.4.2.dist-info/METADATA'
adding 'whisperx-3.4.2.dist-info/WHEEL'
adding 'whisperx-3.4.2.dist-info/entry_points.txt'
adding 'whisperx-3.4.2.dist-info/top_level.txt'
adding 'whisperx-3.4.2.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built whisperx-3.4.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/whisperx-3.4.2...OK
Repacking wheel as ./whisperx-3.4.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for whisperx-3.4.2-py3-none-any.whl
  - ctranslate2<4.5.0 not satisfied by version 4.6.0</pre>
