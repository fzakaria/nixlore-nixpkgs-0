From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10: 10.26.1 -> 10.28.0
Date: Wed, 31 Dec 2025 09:15:29 +0000
Message-ID: <473587.c3701804588@nixpkgs.nixlore.dev>
In-Reply-To: <473587@nixpkgs.nixlore.dev>
References: <473587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473587#issuecomment-3701804588
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many python packages broke, would be nice to fix them first.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473587`
Commit: `8d321014feaa91624a1476b97c89ca9bf8b0d516`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- clipgrab
- stremio
- tartube
- tartube.dist

  :x: 148 packages failed to build:

- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- atuin-desktop
- documenso
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- kilocode-cli
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
- newelle
- pipe-viewer
- pipe-viewer.devdoc
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.fastai
- python313Packages.fastai.dist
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
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.spacy
- python313Packages.spacy-curated-transformers
- python313Packages.spacy-curated-transformers.dist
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
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.vmas
- python313Packages.vmas.dist
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- qtgreet
- sftool-gui
- shopify-cli
- tts
- tts.dist
- voicevox
- webcord-vencord

  :white_check_mark: 260 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- apache-answer
- astro-language-server
- authelia
- auto-editor
- backgroundremover
- backgroundremover.dist
- bash-language-server
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- bumpp
- castero
- castero.dist
- catt
- catt.dist
- cdxgen
- celluloid
- changelogen
- clapper
- clapper-enhancers
- concurrently
- conventional-changelog-cli
- cplay-ng
- cplay-ng.dist
- cspell
- curseradio
- curseradio.dist
- delfin
- dep-scan
- dep-scan.dist
- dmlive
- dra-cla
- e-search
- equibop
- equicord
- fedistar
- feishin
- ff2mpv
- ff2mpv-go
- folo
- gale
- gallery-dl
- gallery-dl.dist
- ghostfolio
- gitbutler
- gitea
- gitea.data
- gitify
- gonic
- gophertube
- gpodder
- haruna
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- heroic
- heroic-unwrapped
- home-assistant-component-tests.media_extractor
- home-assistant-custom-lovelace-modules.custom-sidebar
- homepage-dashboard
- homer
- hydrus
- hydrus.doc
- hypnotix
- immich
- immich-cli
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
- legcord
- linkwarden
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- memos
- mgrep
- minitube
- mkchromecast
- mkchromecast.dist
- monophony
- monophony.dist
- moodle-dl
- moodle-dl.dist
- moonlight
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- n8n
- ni
- nrm
- oxfmt
- paperless-ngx
- paperless-ngx.dist
- parabolic
- parrot
- pear-desktop
- persepolis
- photoqt
- pinchflat
- plex-mpv-shim
- plex-mpv-shim.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- postcss
- previewqt
- prisma_6
- prisma_7
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
- python313Packages.moviepy
- python313Packages.moviepy.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.spacy-loggers
- python313Packages.spacy-loggers.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.wandb
- python313Packages.wandb.dist
- python313Packages.yark
- python313Packages.yark.dist
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- python313Packages.yt-dlp-ejs.dist
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- radio-cli
- radioboat
- rembg
- rembg.dist
- renovate
- sharedown
- shira
- shira.dist
- shoko-webui
- signal-desktop
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- slidev-cli
- somafm-cli
- splayer
- spotdl
- spotdl.dist
- subtitleedit
- svelte-check
- svelte-language-server
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- teleport (teleport_18)
- teleport.client (teleport_18.client)
- teleport_17
- teleport_17.client
- tomato-c
- tuba
- typespec
- umami
- varia
- vencord
- vencord-web-extension
- vesktop
- vidcutter
- vidcutter.dist
- video-downloader
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vscode-extensions.rooveterinaryinc.roo-cline
- vue-language-server
- woodpecker-server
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
- zenn-cli
- zipline

---

Error logs: `x86_64-linux`

atuin-desktop
<pre>  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0
  exit status: 0

  --- stderr

  error occurred in cc-rs: command did not execute successfully (status code exit status: 1): LC_ALL=&quot;C&quot; &quot;/nix/store/r9wbjib6xxjkyb9yvjvrkl4sq61i2lyn-gcc-wrapper-15.2.0/bin/cc&quot; &quot;-O3&quot; &quot;-ffunction-sections&quot; &quot;-fdata-sections&quot; &quot;-fPIC&quot; &quot;-m64&quot; &quot;-I&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-f04a9ba6c0130fed/out&quot; &quot;-I&quot; &quot;oniguruma/src&quot; &quot;-fno-omit-frame-pointer&quot; &quot;-DHAVE_UNISTD_H=1&quot; &quot;-DHAVE_SYS_TYPES_H=1&quot; &quot;-DHAVE_SYS_TIME_H=1&quot; &quot;-o&quot; &quot;/build/source/target/x86_64-unknown-linux-gnu/release/build/onig_sys-f04a9ba6c0130fed/out/a445302c6d3dcb51-st.o&quot; &quot;-c&quot; &quot;oniguruma/src/st.c&quot;

warning: build failed, waiting for other jobs to finish...
       Error failed to build app: failed to build app</pre>

documenso
<pre>Configuring npm
Validating consistency between /build/source/package-lock.json and /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/package-lock.json
Setting npm_config_cache to /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps
Installing dependencies
npm warn Unknown env config &quot;nodedir&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOTCACHED
npm error request to https://registry.npmjs.org/ajv failed: cache mode is &#x27;only-if-cached&#x27; but no cached response is available.
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

sftool-gui
<pre>node_modules/.pnpm/node_modules/.bin/vue-demi-switch: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/vue-demi-fix: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/sh&quot;
Finished pnpmConfigHook
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing tauriBuildHook
/build/source/src-tauri /build/source
cargo-tauri.hook cargoFlags: -j 16 --target x86_64-unknown-linux-gnu --offline --profile release
cargo-tauri.hook tauriFlags: --bundles deb --target x86_64-unknown-linux-gnu
        Info Looking up installed tauri packages to check mismatched versions...
       Error Found version mismatched Tauri packages. Make sure the NPM package and Rust crate versions are on the same major/minor releases:
tauri (v2.6.2) : @tauri-apps/api (v2.5.0)</pre>

shopify-cli
<pre>Progress: resolved 0, reused 1027, downloaded 0, added 954
Progress: resolved 0, reused 1027, downloaded 0, added 959
Progress: resolved 0, reused 1027, downloaded 0, added 964
Progress: resolved 0, reused 1027, downloaded 0, added 968
Progress: resolved 0, reused 1027, downloaded 0, added 974
Progress: resolved 0, reused 1027, downloaded 0, added 982
Progress: resolved 0, reused 1027, downloaded 0, added 994
Progress: resolved 0, reused 1027, downloaded 0, added 1002
Progress: resolved 0, reused 1027, downloaded 0, added 1012
Progress: resolved 0, reused 1027, downloaded 0, added 1023
Progress: resolved 0, reused 1027, downloaded 0, added 1032
Progress: resolved 0, reused 1027, downloaded 0, added 1042
Progress: resolved 0, reused 1027, downloaded 0, added 1049
Progress: resolved 0, reused 1027, downloaded 0, added 1060
Progress: resolved 0, reused 1027, downloaded 0, added 1071
Progress: resolved 0, reused 1027, downloaded 0, added 1081
Progress: resolved 0, reused 1027, downloaded 0, added 1090
Progress: resolved 0, reused 1027, downloaded 0, added 1100
 ERR_PNPM_ENOTDIR  ENOTDIR: not a directory, rename &#x27;/build/source/packages/app/node_modules/react_tmp_5800&#x27; -&gt; &#x27;/build/source/packages/app/node_modules/react&#x27;
Progress: resolved 0, reused 1027, downloaded 0, added 1100</pre>

voicevox
<pre>/build /build/source
/build/source
Installing dependencies
 ERR_PNPM_UNSUPPORTED_ENGINE  Unsupported environment (bad pnpm and/or Node.js version)

Your Node version is incompatible with &quot;/build/source&quot;.

Expected version: &gt;=22.14.0 &lt;23
Got: v24.12.0

This is happening because the package&#x27;s manifest has an engines.node field specified.
To fix this issue, install the required Node version.

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field
</pre>

webcord-vencord
<pre>npm error [--install-strategy &lt;hoisted|nested|shallow|linked&gt;] [--legacy-bundling]
npm error [--global-style] [--omit &lt;dev|optional|peer&gt; [--omit &lt;dev|optional|peer&gt; ...]]
npm error [--include &lt;prod|dev|optional|peer&gt; [--include &lt;prod|dev|optional|peer&gt; ...]]
npm error [--strict-peer-deps] [--foreground-scripts] [--ignore-scripts] [--no-audit]
npm error [--no-bin-links] [--no-fund] [--dry-run]
npm error [-w|--workspace &lt;workspace-name&gt; [-w|--workspace &lt;workspace-name&gt; ...]]
npm error [--workspaces] [--include-workspace-root] [--install-links]
npm error
npm error aliases: clean-install, ic, install-clean, isntall-clean
npm error
npm error Run &quot;npm help ci&quot; for more info
npm error A complete log of this run can be found in: /build/cache/_logs/2025-12-31T09_05_38_080Z-debug-0.log

ERROR: npm failed to install dependencies

Here are a few things you can try, depending on the error:
1. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
2. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>
