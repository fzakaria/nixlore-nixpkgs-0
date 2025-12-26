From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpl: 2.15.0 -> 2.16.0
Date: Fri, 26 Dec 2025 22:45:33 +0000
Message-ID: <471879.c3693443969@nixpkgs.nixlore.dev>
In-Reply-To: <471879@nixpkgs.nixlore.dev>
References: <471879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471879#issuecomment-3693443969
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

obs studio plugins fail on master too, `python313Packages.clu` is caused by this.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471879`
Commit: `05d1e734af254aa1959c43896c2ef95cc92b0c09`

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- vokoscreen

  :x: 4 packages failed to build:

- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-vertical-canvas
- python313Packages.clu
- python313Packages.clu.dist

  :white_check_mark: 287 packages built:

- aider-chat
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-bedrock
- aider-chat-with-bedrock.dist
- aider-chat-with-browser
- aider-chat-with-browser.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- aider-chat-with-playwright
- aider-chat-with-playwright.dist
- aider-chat.dist
- alpaca
- audiobookshelf
- escrotum
- escrotum.dist
- escrotum.man
- ffcast
- ffmpeg-full (ffmpeg_8-full)
- ffmpeg-full.bin (ffmpeg_8-full.bin)
- ffmpeg-full.data (ffmpeg_8-full.data)
- ffmpeg-full.dev (ffmpeg_8-full.dev)
- ffmpeg-full.doc (ffmpeg_8-full.doc)
- ffmpeg-full.lib (ffmpeg_8-full.lib)
- ffmpeg-full.man (ffmpeg_8-full.man)
- ffmpeg_4-full
- ffmpeg_4-full.bin
- ffmpeg_4-full.data
- ffmpeg_4-full.dev
- ffmpeg_4-full.doc
- ffmpeg_4-full.lib
- ffmpeg_4-full.man
- ffmpeg_6-full
- ffmpeg_6-full.bin
- ffmpeg_6-full.data
- ffmpeg_6-full.dev
- ffmpeg_6-full.doc
- ffmpeg_6-full.lib
- ffmpeg_6-full.man
- ffmpeg_7-full
- ffmpeg_7-full.bin
- ffmpeg_7-full.data
- ffmpeg_7-full.dev
- ffmpeg_7-full.doc
- ffmpeg_7-full.lib
- ffmpeg_7-full.man
- ffsubsync
- ffsubsync.dist
- git-sim
- git-sim.dist
- gruut (python313Packages.gruut)
- gruut.dist (python313Packages.gruut.dist)
- handbrake
- home-assistant-component-tests.tami4
- imagination
- immich
- jellyfin
- jellyfin-ffmpeg
- jellyfin-ffmpeg.bin
- jellyfin-ffmpeg.data
- jellyfin-ffmpeg.dev
- jellyfin-ffmpeg.doc
- jellyfin-ffmpeg.lib
- jellyfin-ffmpeg.man
- kdePackages.kdenlive
- kdePackages.kdenlive.debug
- kdePackages.kdenlive.dev
- kdePackages.kdenlive.devtools
- lacus
- lacus.dist
- libvpl
- liquidsoap
- manim
- manim-slides
- manim-slides.dist
- manim.dist
- midivisualizer
- mpvScripts.autosubsync-mpv
- newelle
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- open-webui
- open-webui.dist
- owncast
- peek
- printrun
- printrun.dist
- python312Packages.aigpy
- python312Packages.aigpy.dist
- python312Packages.auditok
- python312Packages.auditok.dist
- python312Packages.clu
- python312Packages.clu.dist
- python312Packages.dm-sonnet
- python312Packages.dm-sonnet.dist
- python312Packages.encodec
- python312Packages.encodec.dist
- python312Packages.executorch
- python312Packages.executorch.dist
- python312Packages.gdsfactory
- python312Packages.gdsfactory.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.gruut
- python312Packages.gruut.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.manimgl
- python312Packages.manimgl.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.moderngl-window
- python312Packages.moderngl-window.dist
- python312Packages.pyannote-audio
- python312Packages.pyannote-audio.dist
- python312Packages.pydub
- python312Packages.pydub.dist
- python312Packages.pyglet
- python312Packages.pyglet.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.pyrender
- python312Packages.pyrender.dist
- python312Packages.pytmx
- python312Packages.pytmx.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.speechbrain
- python312Packages.speechbrain.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python312Packages.tensorflow-datasets
- python312Packages.tensorflow-datasets.dist
- python312Packages.torch-audiomentations
- python312Packages.torch-audiomentations.dist
- python312Packages.torch-pitch-shift
- python312Packages.torch-pitch-shift.dist
- python312Packages.torchaudio
- python312Packages.torchaudio.dist
- python312Packages.torchcrepe
- python312Packages.torchcrepe.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- vllm (python312Packages.vllm)
- vllm.dist (python312Packages.vllm.dist)
- python312Packages.vmas
- python312Packages.vmas.dist
- python312Packages.whisperx
- python312Packages.whisperx.dist
- python313Packages.aigpy
- python313Packages.aigpy.dist
- python313Packages.auditok
- python313Packages.auditok.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.encodec
- python313Packages.encodec.dist
- python313Packages.executorch
- python313Packages.executorch.dist
- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.manimgl
- python313Packages.manimgl.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.moderngl-window
- python313Packages.moderngl-window.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydub
- python313Packages.pydub.dist
- python313Packages.pyglet
- python313Packages.pyglet.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.pyrender
- python313Packages.pyrender.dist
- python313Packages.pytmx
- python313Packages.pytmx.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.speechbrain
- python313Packages.speechbrain.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python313Packages.torch-audiomentations
- python313Packages.torch-audiomentations.dist
- python313Packages.torch-pitch-shift
- python313Packages.torch-pitch-shift.dist
- python313Packages.torchaudio
- python313Packages.torchaudio.dist
- python313Packages.torchcrepe
- python313Packages.torchcrepe.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vllm
- python313Packages.vllm.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- rembg
- rembg.dist
- restream
- rofi-screenshot
- szurubooru.server
- szurubooru.server.dist
- tidal-dl
- tidal-dl.dist
- tone
- tts
- tts.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- wlr-layout-ui
- wlr-layout-ui.dist

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-color-monitor
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

python313Packages.clu
<pre>    new_node = getattr(to, cls)()

clu/metrics_test.py::MetricsTest::test_loss_std
  /nix/store/h1nv6gkfigqqriz0r2ybyq79xxrwxm8p-python3.13-jax-0.8.1/lib/python3.13/site-packages/jax/_src/linear_util.py:421: DeprecationWarning: Passing arguments &#x27;a&#x27;, &#x27;a_min&#x27; or &#x27;a_max&#x27; to jax.numpy.clip is deprecated. Please use &#x27;arr&#x27;, &#x27;min&#x27; or &#x27;max&#x27; respectively instead.
    ans = _fun(*args, **kwargs)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED clu/periodic_actions_test.py::PeriodicCallbackTest::test_async_execution - AssertionError: Lists differ: [0, 2, 1, 3] != [0, 1, 2, 3]

First differing element 1:
2
1

- [0, 2, 1, 3]
?        ---

+ [0, 1, 2, 3]
?     +++
==== 1 failed, 328 passed, 11 skipped, 1 deselected, 517 warnings in 14.37s ====</pre>
