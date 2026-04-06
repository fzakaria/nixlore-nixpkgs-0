From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.speechbrain: 1.0.3 -> 1.1.0
Date: Mon, 06 Apr 2026 08:06:01 +0000
Message-ID: <506614.r4060944636@nixpkgs.nixlore.dev>
In-Reply-To: <506614@nixpkgs.nixlore.dev>
References: <506614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506614#pullrequestreview-4060944636
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 506614`
Commit: `2fa9881d313ad297d3824e8eb30eefc9bb35a8a4`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.whisperx
- python314Packages.whisperx.dist

  :white_check_mark: 10 packages built:

- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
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

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
