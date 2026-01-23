From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.6.5 -> 2.6.6
Date: Fri, 23 Jan 2026 13:58:33 +0000
Message-ID: <482969.c3790362483@nixpkgs.nixlore.dev>
In-Reply-To: <482969@nixpkgs.nixlore.dev>
References: <482969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482969#issuecomment-3790362483
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: most failed packages are the result of the `swift` failure after the latest staging merge. I'm not sure why `swift` itself is not listed as a failure in the report.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482969`
Commit: `ed05fc25bb1d888071a7ac36f2c2571cccb85dbc`

---
### `aarch64-darwin`

  :x: 70 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- dmlive
- dra-cla
- feishin
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- hydrus
- hydrus.doc
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- mov-cli
- mov-cli.dist
- mpv
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- previewqt
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.skrl
- python314Packages.skrl.dist
- radio-cli
- somafm-cli
- subtitleedit
- switchfin
- tomato-c
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

  :white_check_mark: 143 packages built:

- auto-editor
- backgroundremover
- backgroundremover.dist
- botamusique
- catt
- catt.dist
- deno
- era
- gallery-dl
- gallery-dl.dist
- gleam
- kodiPackages.sendtokodi
- mkchromecast
- mkchromecast.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-ollama
- python313Packages.llama-index-embeddings-ollama.dist
- python313Packages.llama-index-embeddings-openai
- python313Packages.llama-index-embeddings-openai.dist
- python313Packages.llama-index-graph-stores-neo4j
- python313Packages.llama-index-graph-stores-neo4j.dist
- python313Packages.llama-index-graph-stores-neptune
- python313Packages.llama-index-graph-stores-neptune.dist
- python313Packages.llama-index-indices-managed-llama-cloud
- python313Packages.llama-index-indices-managed-llama-cloud.dist
- python313Packages.llama-index-legacy
- python313Packages.llama-index-legacy.dist
- python313Packages.llama-index-llms-ollama
- python313Packages.llama-index-llms-ollama.dist
- python313Packages.llama-index-llms-openai
- python313Packages.llama-index-llms-openai-like
- python313Packages.llama-index-llms-openai-like.dist
- python313Packages.llama-index-llms-openai.dist
- python313Packages.llama-index-multi-modal-llms-openai
- python313Packages.llama-index-multi-modal-llms-openai.dist
- python313Packages.llama-index-readers-database
- python313Packages.llama-index-readers-database.dist
- python313Packages.llama-index-readers-file
- python313Packages.llama-index-readers-file.dist
- python313Packages.llama-index-readers-json
- python313Packages.llama-index-readers-json.dist
- python313Packages.llama-index-readers-llama-parse
- python313Packages.llama-index-readers-llama-parse.dist
- python313Packages.llama-index-readers-s3
- python313Packages.llama-index-readers-s3.dist
- python313Packages.llama-index-readers-twitter
- python313Packages.llama-index-readers-twitter.dist
- python313Packages.llama-index-readers-txtai
- python313Packages.llama-index-readers-txtai.dist
- python313Packages.llama-index-readers-weather
- python313Packages.llama-index-readers-weather.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.spacy-lookups-data
- python313Packages.spacy-lookups-data.dist
- python313Packages.spacy-transformers
- python313Packages.spacy-transformers.dist
- python313Packages.spacy.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp.dist
- quarto
- quartoMinimal
- rstudio
- rstudioWrapper
- shira
- shira.dist
- spotdl
- spotdl.dist
- szurubooru.server
- szurubooru.server.dist
- tts
- tts.dist
- video-downloader
- yewtube
- yewtube.dist
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytmdl
- ytmdl.dist

---

Error logs: `aarch64-darwin`

gpodder
<pre>
                    if sys.platform == &quot;darwin&quot; and port == 5000:
                        print(
                            &quot;On macOS, try searching for and disabling&quot;
                            &quot; &#x27;AirPlay Receiver&#x27; in System Settings.&quot;,
                            file=sys.stderr,
                        )

&gt;               sys.exit(1)
E               SystemExit: 1

/nix/store/0i6wz9c788hkvgxy77qmcaf62imdajv5-python3.13-werkzeug-3.1.4/lib/python3.13/site-packages/werkzeug/serving.py:782: SystemExit
---------------------------- Captured stderr setup -----------------------------
Operation not permitted
=========================== short test summary info ============================
ERROR tests/test_feedcore.py::test_easy - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect - SystemExit: 1
ERROR tests/test_feedcore.py::test_redirect_loop - SystemExit: 1
ERROR tests/test_feedcore.py::test_temporary_error_retry - SystemExit: 1
============================== 4 errors in 0.24s ===============================</pre>

pinchflat
<pre>    (public_key 1.20.1) pubkey_os_cacerts.erl:301: :pubkey_os_cacerts.conv_error_reason(:no_cacerts_found)
    (public_key 1.20.1) pubkey_os_cacerts.erl:56: :pubkey_os_cacerts.get/0
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:101: Esbuild.NpmRegistry.do_fetch/1
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:67: Esbuild.NpmRegistry.fetch_file!/2
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:46: Esbuild.NpmRegistry.fetch_package!/2
    (esbuild 0.10.0) lib/esbuild.ex:241: Esbuild.install/0
    (elixir 1.18.4) lib/task/supervised.ex:101: Task.Supervised.invoke_mfa/2
Function: #Function&lt;1.110144940/0 in Esbuild.install&gt;
    Args: []

11:16:52.468 [debug] Downloading esbuild from https://registry.npmjs.org/@esbuild/darwin-arm64/0.17.11
** (ErlangError) Erlang error: :enoent
    :erlang.open_port({:spawn_executable, ~c&quot;/nix/var/nix/b/4ncbf0yd8nd9k6dl61w1smdafr/source/_build/esbuild-darwin-arm64&quot;}, [:use_stdio, :stderr_to_stdout, {:env, [{~c&quot;NODE_PATH&quot;, ~c&quot;/nix/var/nix/b/4ncbf0yd8nd9k6dl61w1smdafr/source/deps&quot;}]}, {:cd, &quot;/nix/var/nix/b/4ncbf0yd8nd9k6dl61w1smdafr/source/assets&quot;}, :exit_status, :binary, :hide, {:args, [&quot;js/app.js&quot;, &quot;--bundle&quot;, &quot;--target=es2017&quot;, &quot;--outdir=../priv/static/assets&quot;, &quot;--external:/fonts/*&quot;, &quot;--external:/images/*&quot;, &quot;--minify&quot;]}])
    (elixir 1.18.4) lib/system.ex:1131: System.do_cmd/3
    (esbuild 0.10.0) lib/esbuild.ex:184: Esbuild.run/2
    (esbuild 0.10.0) lib/mix/tasks/esbuild.ex:56: Mix.Tasks.Esbuild.install_and_run/1
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (elixir 1.18.4) lib/enum.ex:987: Enum.&quot;-each/2-lists^foreach/1-0-&quot;/2
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (mix 1.18.4) lib/mix/cli.ex:107: Mix.CLI.run_task/2</pre>
