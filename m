From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] yt-dlp: 2025.10.22 -> 2025.11.12, add JS runtime
Date: Sun, 16 Nov 2025 23:41:01 +0000
Message-ID: <462410.c3539484583@nixpkgs.nixlore.dev>
In-Reply-To: <462410@nixpkgs.nixlore.dev>
References: <462410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462410#issuecomment-3539484583
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running nixpkgs-review for all four platforms at https://github.com/Mynacol/nixpkgs-review-gha/actions/runs/19413881422.

Edit: the Linux runners are terminated (probably due to low RAM), I instead ran nixpkgs-review on another linux-x86_64 machine.
The macOS runners nominally finished. The aarch64 one was very successful, the x86_64 one not so much.

---

### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :x: 4 packages failed to build:

- gpodder
- pinchflat
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist

  :white_check_mark: 199 packages built:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- auto-editor
- auto-editor.dist
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-media-player
- jellyfin-tui
- kodiPackages.sendtokodi
- moodle-dl
- moodle-dl.dist
- mov-cli
- mov-cli.dist
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- previewqt
- python312Packages.baselines
- python312Packages.baselines.dist
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.dalle-mini
- python312Packages.dalle-mini.dist
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python312Packages.yark
- python312Packages.yark.dist
- yt-dlp (python312Packages.yt-dlp)
- python312Packages.yt-dlp-ejs
- python312Packages.yt-dlp-ejs.dist
- yt-dlp-light (python312Packages.yt-dlp-light)
- yt-dlp-light.dist (python312Packages.yt-dlp-light.dist)
- yt-dlp.dist (python312Packages.yt-dlp.dist)
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- python313Packages.yt-dlp
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- python313Packages.yt-dlp-light
- python313Packages.yt-dlp-light.dist
- python313Packages.yt-dlp.dist
- radio-cli
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- tomato-c
- tts
- tts.dist
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `aarch64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try disabling the &#x27;AirPlay Receiver&#x27; service&quot;
                            &quot; from System Preferences -&gt; General -&gt; AirDrop &amp; Handoff.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/jrjlb5zx8rq41b7iylx33vjbw3imqn54-python3.11-werkzeug-3.1.3/lib/python3.11/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 0.87s ===============================</pre>

pinchflat
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0c6x8l877p3x7hyn3r6n9xngcmbkky5c-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

python312Packages.spacy-curated-transformers
<pre>adding &#x27;spacy_curated_transformers/tokenization/sentencepiece_encoder.py&#x27;
adding &#x27;spacy_curated_transformers/tokenization/types.py&#x27;
adding &#x27;spacy_curated_transformers/tokenization/wordpiece_encoder.py&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/METADATA&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/WHEEL&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/entry_points.txt&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/top_level.txt&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/zip-safe&#x27;
adding &#x27;spacy_curated_transformers-0.3.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built spacy_curated_transformers-0.3.0-py2.py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spacy_curated_transformers-0.3.0-py2.py3-none-any.whl
  - curated-transformers&lt;0.2.0,&gt;=0.1.0 not satisfied by version 2.0.1
  - curated-tokenizers&lt;0.1.0,&gt;=0.0.9 not satisfied by version 2.0.0</pre>

---

### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 2 packages marked as broken and skipped:

- archivebox
- archivebox.dist

  :x: 96 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- gpodder
- pinchflat
- python312Packages.fastai
- python312Packages.fastai.dist
- python312Packages.k-diffusion
- python312Packages.k-diffusion.dist
- python312Packages.llama-cloud-services
- python312Packages.llama-cloud-services.dist
- python312Packages.llama-index
- python312Packages.llama-index-agent-openai
- python312Packages.llama-index-agent-openai.dist
- python312Packages.llama-index-cli
- python312Packages.llama-index-cli.dist
- python312Packages.llama-index-core
- python312Packages.llama-index-core.dist
- python312Packages.llama-index-embeddings-gemini
- python312Packages.llama-index-embeddings-gemini.dist
- python312Packages.llama-index-embeddings-google
- python312Packages.llama-index-embeddings-google.dist
- python312Packages.llama-index-embeddings-huggingface
- python312Packages.llama-index-embeddings-huggingface.dist
- python312Packages.llama-index-embeddings-ollama
- python312Packages.llama-index-embeddings-ollama.dist
- python312Packages.llama-index-embeddings-openai
- python312Packages.llama-index-embeddings-openai.dist
- python312Packages.llama-index-graph-stores-nebula
- python312Packages.llama-index-graph-stores-nebula.dist
- python312Packages.llama-index-graph-stores-neo4j
- python312Packages.llama-index-graph-stores-neo4j.dist
- python312Packages.llama-index-graph-stores-neptune
- python312Packages.llama-index-graph-stores-neptune.dist
- python312Packages.llama-index-indices-managed-llama-cloud
- python312Packages.llama-index-indices-managed-llama-cloud.dist
- python312Packages.llama-index-legacy
- python312Packages.llama-index-legacy.dist
- python312Packages.llama-index-llms-ollama
- python312Packages.llama-index-llms-ollama.dist
- python312Packages.llama-index-llms-openai
- python312Packages.llama-index-llms-openai-like
- python312Packages.llama-index-llms-openai-like.dist
- python312Packages.llama-index-llms-openai.dist
- python312Packages.llama-index-multi-modal-llms-openai
- python312Packages.llama-index-multi-modal-llms-openai.dist
- python312Packages.llama-index-program-openai
- python312Packages.llama-index-program-openai.dist
- python312Packages.llama-index-question-gen-openai
- python312Packages.llama-index-question-gen-openai.dist
- python312Packages.llama-index-readers-database
- python312Packages.llama-index-readers-database.dist
- python312Packages.llama-index-readers-file
- python312Packages.llama-index-readers-file.dist
- python312Packages.llama-index-readers-json
- python312Packages.llama-index-readers-json.dist
- python312Packages.llama-index-readers-llama-parse
- python312Packages.llama-index-readers-llama-parse.dist
- python312Packages.llama-index-readers-s3
- python312Packages.llama-index-readers-s3.dist
- python312Packages.llama-index-readers-twitter
- python312Packages.llama-index-readers-twitter.dist
- python312Packages.llama-index-readers-txtai
- python312Packages.llama-index-readers-txtai.dist
- python312Packages.llama-index-readers-weather
- python312Packages.llama-index-readers-weather.dist
- python312Packages.llama-index-vector-stores-chroma
- python312Packages.llama-index-vector-stores-chroma.dist
- python312Packages.llama-index-vector-stores-google
- python312Packages.llama-index-vector-stores-google.dist
- python312Packages.llama-index-vector-stores-qdrant
- python312Packages.llama-index-vector-stores-qdrant.dist
- python312Packages.llama-index.dist
- python312Packages.llama-parse
- python312Packages.llama-parse.dist
- python312Packages.skrl
- python312Packages.skrl.dist
- python312Packages.spacy
- python312Packages.spacy-curated-transformers
- python312Packages.spacy-curated-transformers.dist
- python312Packages.spacy-loggers
- python312Packages.spacy-loggers.dist
- python312Packages.spacy-lookups-data
- python312Packages.spacy-lookups-data.dist
- python312Packages.spacy-transformers
- python312Packages.spacy-transformers.dist
- python312Packages.spacy.dist
- python312Packages.textacy
- python312Packages.textacy.dist
- python312Packages.textnets
- python312Packages.textnets.dist
- python312Packages.wandb
- python312Packages.wandb.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist

  :white_check_mark: 101 packages built:

- ani-cli
- auto-editor
- auto-editor.dist
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-media-player
- jellyfin-tui
- kodiPackages.sendtokodi
- moodle-dl
- moodle-dl.dist
- mov-cli
- mov-cli.dist
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pipe-viewer
- pipe-viewer.devdoc
- plex-media-player
- previewqt
- python312Packages.bsuite
- python312Packages.bsuite.dist
- python312Packages.gym
- python312Packages.gym.dist
- python312Packages.moviepy
- python312Packages.moviepy.dist
- python312Packages.mpv
- python312Packages.mpv.dist
- python312Packages.tubeup
- python312Packages.tubeup.dist
- python312Packages.yark
- python312Packages.yark.dist
- yt-dlp (python312Packages.yt-dlp)
- python312Packages.yt-dlp-ejs
- python312Packages.yt-dlp-ejs.dist
- yt-dlp-light (python312Packages.yt-dlp-light)
- yt-dlp-light.dist (python312Packages.yt-dlp-light.dist)
- yt-dlp.dist (python312Packages.yt-dlp.dist)
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- python313Packages.yt-dlp
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- python313Packages.yt-dlp-light
- python313Packages.yt-dlp-light.dist
- python313Packages.yt-dlp.dist
- radio-cli
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- tomato-c
- video-downloader
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try disabling the &#x27;AirPlay Receiver&#x27; service&quot;
                            &quot; from System Preferences -&gt; General -&gt; AirDrop &amp; Handoff.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/l0hv0nipv5z0rmjxmgqa7k9cxgdhf8jv-python3.11-werkzeug-3.1.3/lib/python3.11/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 2.51s ===============================</pre>

pinchflat
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/0c6x8l877p3x7hyn3r6n9xngcmbkky5c-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
** (Mix) failed to open a TCP socket while acquiring a lock, reason: :eperm</pre>

python312Packages.wandb
<pre>    asyncio.wait_for(done_waiting.wait(), timeout=1)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

tests/unit_tests/test_mailbox.py::test_unblocks_wait_async[no_wandb_core-abandon]
tests/unit_tests/test_mailbox.py::test_unblocks_wait_async[wandb_core-abandon]
  /nix/build/nix-13200-2817315097/source/tests/unit_tests/test_mailbox.py:187: RuntimeWarning: coroutine &#x27;wait_for&#x27; was never awaited
    asyncio.wait_for(abandoned.wait(), timeout=1)
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit_tests/test_wandb_login.py::test_login_invalid_key[no_wandb_core] - wandb.sdk.service.service.ServiceStartTimeoutError: Timed out waiting for wandb service to start after 30.0 seconds. Try increasing the timeout with the `_service_wait` setting.
FAILED tests/unit_tests/test_cli.py::test_sync_gc[no_wandb_core] - AssertionError: assert 1 == 0
 +  where 1 = &lt;Result SystemExit(1)&gt;.exit_code
 +    where &lt;Result SystemExit(1)&gt; = invoke(&lt;Command sync&gt;, [&#x27;--clean&#x27;, &#x27;--clean-old-hours&#x27;, &#x27;2&#x27;], input=&#x27;y\n&#x27;)
 +      where invoke = &lt;click.testing.CliRunner object at 0x180e69a60&gt;.invoke
 +      and   &lt;Command sync&gt; = cli.sync
= 2 failed, 2965 passed, 114 skipped, 68 xfailed, 8 xpassed, 10 warnings in 1272.57s (0:21:12) =</pre>
