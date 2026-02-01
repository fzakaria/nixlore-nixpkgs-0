From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.6.6 -> 2.6.7
Date: Sun, 01 Feb 2026 08:44:11 +0000
Message-ID: <485583.c3830630679@nixpkgs.nixlore.dev>
In-Reply-To: <485583@nixpkgs.nixlore.dev>
References: <485583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485583#issuecomment-3830630679
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Edit: these failures seem unrelated to the Deno upgrade

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485583`
Commit: `b96096fdab7c4869484830af3cb25aa9dfd39e2d`

---
### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- clipgrab
- stremio
- tartube
- tartube.dist

  :x: 128 packages failed to build:

- alpaca
- backgroundremover
- backgroundremover.dist
- castero
- castero.dist
- hydrus
- hydrus.doc
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- newelle
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.kokoro
- python313Packages.kokoro.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.llama-cloud-services
- python313Packages.llama-cloud-services.dist
- python313Packages.llama-index
- python313Packages.llama-index-cli
- python313Packages.llama-index-cli.dist
- python313Packages.llama-index-core
- python313Packages.llama-index-core.dist
- python313Packages.llama-index-embeddings-gemini
- python313Packages.llama-index-embeddings-gemini.dist
- python313Packages.llama-index-embeddings-google
- python313Packages.llama-index-embeddings-google.dist
- python313Packages.llama-index-embeddings-huggingface
- python313Packages.llama-index-embeddings-huggingface.dist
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
- python313Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling.dist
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
- python313Packages.llama-index-vector-stores-chroma
- python313Packages.llama-index-vector-stores-chroma.dist
- python313Packages.llama-index-vector-stores-google
- python313Packages.llama-index-vector-stores-google.dist
- python313Packages.llama-index-vector-stores-milvus
- python313Packages.llama-index-vector-stores-milvus.dist
- python313Packages.llama-index-vector-stores-postgres
- python313Packages.llama-index-vector-stores-postgres.dist
- python313Packages.llama-index-vector-stores-qdrant
- python313Packages.llama-index-vector-stores-qdrant.dist
- python313Packages.llama-index.dist
- python313Packages.llama-parse
- python313Packages.llama-parse.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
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
- python313Packages.stable-baselines3
- python313Packages.stable-baselines3.dist
- python313Packages.textacy
- python313Packages.textacy.dist
- python313Packages.textnets
- python313Packages.textnets.dist
- python313Packages.tianshou
- python313Packages.tianshou.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist

  :white_check_mark: 166 packages built:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- catt
- catt.dist
- celluloid
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- deno
- dmlive
- dra-cla
- era
- feishin
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gleam
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.audiotube.debug
- kdePackages.audiotube.dev
- kdePackages.audiotube.devtools
- kdePackages.kalarm
- kdePackages.kalarm.debug
- kdePackages.kalarm.dev
- kdePackages.kalarm.devtools
- kdePackages.plasmatube
- kdePackages.plasmatube.debug
- kdePackages.plasmatube.dev
- kdePackages.plasmatube.devtools
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- liquidsoap
- lollypop
- memento
- minitube
- mkchromecast
- mkchromecast.dist
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.mpv
- python314Packages.mpv.dist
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
- qimgv
- qtgreet
- quarto
- quartoMinimal
- radiance-vj
- radio-cli
- radioboat
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- windmill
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

Error logs: `aarch64-linux`

castero
<pre>Traceback (most recent call last):
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 66, in &lt;module&gt;
    find_packages(out_path, site_packages_path, [f&quot;this derivation: {out_path}&quot;])
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 63, in find_packages
    find_packages(Path(build_input), site_packages_path, parents + [build_input])
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 63, in find_packages
    find_packages(Path(build_input), site_packages_path, parents + [build_input])
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 63, in find_packages
    find_packages(Path(build_input), site_packages_path, parents + [build_input])
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 56, in find_packages
    add_entry(get_name(dist), dist.version, store_path, parents)
              ~~~~~~~~^^^^^^
  File &quot;/nix/store/ssxs0kj7akqn4yjmin0y3j7gpr0kf0fk-catch_conflicts.py&quot;, line 16, in get_name
    return dist.metadata[&#x27;name&#x27;].lower().replace(&#x27;-&#x27;, &#x27;_&#x27;)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;NoneType&#x27; object has no attribute &#x27;lower&#x27;</pre>

hydrus
<pre>Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/00gm9xrx9psypwvzvzif0h6b80napa1s-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/static/zoom_switch.png&quot;
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
no configure script, doing nothing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;glibPreInstallPhase&quot;}
Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
/nix/store/1h54q1q9l90ah5wkm5vadsjzamprriva-stdenv-linux/setup: line 1773: mkdocs: command not found</pre>

python313Packages.moviepy
<pre>adding &#x27;moviepy/video/tools/interpolators.py&#x27;
adding &#x27;moviepy/video/tools/subtitles.py&#x27;
adding &#x27;moviepy-2.2.1.dist-info/licenses/LICENCE.txt&#x27;
adding &#x27;moviepy-2.2.1.dist-info/METADATA&#x27;
adding &#x27;moviepy-2.2.1.dist-info/WHEEL&#x27;
adding &#x27;moviepy-2.2.1.dist-info/top_level.txt&#x27;
adding &#x27;moviepy-2.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built moviepy-2.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/moviepy-2.2.1...OK
Repacking wheel as ./moviepy-2.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for moviepy-2.2.1-py3-none-any.whl
  - pillow not installed</pre>
