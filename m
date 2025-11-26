From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whisper-cpp: add optional FFmpeg support
Date: Wed, 26 Nov 2025 11:58:34 +0000
Message-ID: <463682.c3580981689@nixpkgs.nixlore.dev>
In-Reply-To: <463682@nixpkgs.nixlore.dev>
References: <463682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463682#issuecomment-3580981689
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 463682`
Commit: [`4808f887872361f890a5387b7c1e95093302610b`](https://github.com/NixOS/nixpkgs/commit/4808f887872361f890a5387b7c1e95093302610b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4808f887872361f890a5387b7c1e95093302610b..pull/463682/head))
Merge: [`94944cb20dc5fdc2c75bc37e83f4109220194901`](https://github.com/NixOS/nixpkgs/commit/94944cb20dc5fdc2c75bc37e83f4109220194901)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19698705349

---
### `x86_64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = false)

  :x: 18 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- tts
- tts.dist

  :white_check_mark: 77 packages built:

- aider-chat
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffsubsync
- ffsubsync.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- lacus
- lacus.dist
- mpvScripts.autosubsync-mpv
- owncast
- printrun
- printrun.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- restream
- tidal-dl
- tidal-dl.dist
- tone
- whisper-cpp
- whisper-cpp-vulkan

---

Error logs: `aarch64-darwin`

python312Packages.gradio
<pre>js/chatbot -&gt; dist
js/core -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-5.38.2-py3-none-any.whl
Finished creating a wheel...
deleting: gradio/_frontend_code/lite/examples/transformers_basic/run.py
/nix/build/nix-13008-2606643763/source/dist /nix/build/nix-13008-2606643763/source
Unpacking to: unpacked/gradio-5.38.2...OK
Repacking wheel as ./gradio-5.38.2-py3-none-any.whl...OK
/nix/build/nix-13008-2606643763/source
Finished executing pypaBuildPhase
buildPhase completed in 23 minutes 2 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-5.38.2-py3-none-any.whl
  - pillow&lt;12.0,&gt;=8.0 not satisfied by version 12.0.0</pre>

python313Packages.gradio
<pre>js/chatbot -&gt; dist
js/core -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-5.38.2-py3-none-any.whl
Finished creating a wheel...
deleting: gradio/_frontend_code/lite/examples/transformers_basic/run.py
/nix/build/nix-13008-2606643766/source/dist /nix/build/nix-13008-2606643766/source
Unpacking to: unpacked/gradio-5.38.2...OK
Repacking wheel as ./gradio-5.38.2-py3-none-any.whl...OK
/nix/build/nix-13008-2606643766/source
Finished executing pypaBuildPhase
buildPhase completed in 22 minutes 42 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-5.38.2-py3-none-any.whl
  - pillow&lt;12.0,&gt;=8.0 not satisfied by version 12.0.0</pre>
