From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.30.0
Date: Sat, 07 Feb 2026 23:27:27 +0000
Message-ID: <488068.c3865743013@nixpkgs.nixlore.dev>
In-Reply-To: <488068@nixpkgs.nixlore.dev>
References: <488068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488068#issuecomment-3865743013
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This update breaks the following packages:
- cdxgen
- depscan
- ghostfolio
- linkwarden
- prisma_6
- prisma_7
- umami

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488068`
Commit: `e12371fbc4454ffa3da3d3a2d271ce9c74e54e0e`

---
### `x86_64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- clipgrab
- stremio
- tartube
- tartube.dist

  :x: 11 packages failed to build:

- cdxgen
- dep-scan
- dep-scan.dist
- documenso
- ghostfolio
- kilocode-cli
- linkwarden
- prisma_6
- prisma_7
- sftool-gui
- umami

  :white_check_mark: 413 packages built:

- adl
- aider-chat-full
- aider-chat-full.dist
- aider-chat-with-help
- aider-chat-with-help.dist
- alpaca
- ani-cli
- anime-downloader
- anime-downloader.dist
- apache-airflow
- apache-airflow.dist
- apache-answer
- astro-language-server
- authelia
- auto-editor
- backgroundremover
- backgroundremover.dist
- bash-language-server
- bilibili-tui
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- bumpp
- castero
- castero.dist
- catt
- catt.dist
- celluloid
- changelogen
- clapper
- clapper-enhancers
- claude-code-router
- concurrently
- conventional-changelog-cli
- cplay-ng
- cplay-ng.dist
- cspell
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- e-search
- en-croissant
- equicord
- fedistar
- feishin
- ff2mpv
- ff2mpv-go
- filebrowser
- folo
- froide
- froide-govplan
- froide-govplan.dist
- froide.dist
- gale
- gallery-dl
- gallery-dl.dist
- gitbutler
- gitea
- gitea.data
- gitify
- gitlab-duo
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- haskellPackages.tailwind
- haskellPackages.tailwind.doc
- heroic
- heroic-unwrapped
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
- linux-wallpaperengine
- liquidsoap
- lollypop
- memento
- memos
- metacubexd
- mgrep
- minari (python313Packages.minari)
- minari.dist (python313Packages.minari.dist)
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
- newelle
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
- pipe-viewer
- pipe-viewer.devdoc
- pipeline
- plex-mpv-shim
- plex-mpv-shim.dist
- pnpm (pnpm_10)
- pocket-id
- podman-desktop
- postcss
- previewqt
- python313Packages.ale-py
- python313Packages.ale-py.dist
- python313Packages.baselines
- python313Packages.baselines.dist
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.brax
- python313Packages.brax.dist
- python313Packages.bsuite
- python313Packages.bsuite.dist
- python313Packages.cltk
- python313Packages.cltk.dist
- python313Packages.dalle-mini
- python313Packages.dalle-mini.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.gym
- python313Packages.gym.dist
- python313Packages.gymnasium
- python313Packages.gymnasium.dist
- python313Packages.k-diffusion
- python313Packages.k-diffusion.dist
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
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.pettingzoo
- python313Packages.pettingzoo.dist
- python313Packages.shimmy
- python313Packages.shimmy.dist
- python313Packages.skrl
- python313Packages.skrl.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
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
- python313Packages.torchrl
- python313Packages.torchrl.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.vmas
- python313Packages.vmas.dist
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
- python314Packages.bsuite
- python314Packages.bsuite.dist
- python314Packages.gradio
- python314Packages.gradio-client
- python314Packages.gradio-client.dist
- python314Packages.gradio-pdf
- python314Packages.gradio-pdf.dist
- python314Packages.gradio.dist
- python314Packages.gym
- python314Packages.gym.dist
- python314Packages.k-diffusion
- python314Packages.k-diffusion.dist
- python314Packages.moviepy
- python314Packages.moviepy.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.spacy-loggers
- python314Packages.spacy-loggers.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- python314Packages.wandb
- python314Packages.wandb.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-ejs.dist
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- rembg
- rembg.dist
- renovate
- sharedown
- sharkey
- shira
- shira.dist
- shoko-webui
- shopify-cli
- signal-desktop
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- slidev-cli
- somafm-cli
- splayer
- spotdl
- spotdl.dist
- sub-store
- sub-store-frontend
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
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tsx
- tts
- tts.dist
- tuba
- turborepo-remote-cache
- typespec
- varia
- vencord
- vencord-web-extension
- vesktop
- vidcutter
- vidcutter.dist
- video-downloader
- vikunja
- vikunja-desktop
- voicevox
- vscode-extensions.eamodio.gitlens
- vscode-extensions.kilocode.kilo-code
- vscode-extensions.rooveterinaryinc.roo-cline
- vue-language-server
- webcord-vencord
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
- zulip

---

Error logs: `x86_64-linux`

cdxgen
<pre>Configuring pnpm store
/build /build/source
/build/source
Installing dependencies
Scope: all 7 workspace projects
 ERR_PNPM_OUTDATED_LOCKFILE  Cannot install with &quot;frozen-lockfile&quot; because pnpm-lock.yaml is not up to date with &lt;ROOT&gt;/test/data/package-json/v1/package.json

Note that in CI environments this setting is true by default. If you still need to run install in such cases, use &quot;pnpm install --no-frozen-lockfile&quot;

  Failure reason:
  specifiers in the lockfile don&#x27;t match specifiers in package.json:
* 19 dependencies were added: @wordpress/babel-preset-default@^1.2.0, babel-core@^6.26.3, babel-eslint@^8.2.3, babel-loader@^7.1.4, classnames@^2.2.5, cross-env@^5.1.5, css-loader@^0.28.11, eslint@^4.19.1, extract-text-webpack-plugin@^3.0.2, node-sass@^4.9.0, postcss-loader@^2.1.5, raw-loader@^0.5.1, sass-loader@^6.0.7, style-loader@^0.19.1, webpack@^3.11.0, react@16.2.0, react-autosize-textarea@2.0.0, react-dom@16.2.0, react-sortable-hoc@^0.6.8

ERROR: pnpm failed to install dependencies

If you see ERR_PNPM_NO_OFFLINE_TARBALL above this, follow these to fix the issue:
1. Set pnpmDeps.hash to &quot;&quot; (empty string)
2. Build the derivation and wait for it to fail with a hash mismatch
3. Copy the &#x27;got: sha256-&#x27; value back into the pnpmDeps.hash field
</pre>

kilocode-cli
<pre>@kilocode/cli:deps:install: npm warn Unknown env config &quot;package-import-method&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;manage-package-manager-versions&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;store-dir&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;package-import-method&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm error Exit handler never called!
@kilocode/cli:deps:install: npm error This is an error with npm itself. Please report this error at:
@kilocode/cli:deps:install: npm error   &lt;https://github.com/npm/cli/issues&gt;
@kilocode/cli:deps:install: npm error A complete log of this run can be found in: /build/tmp.lFhjSJ9nlJ/.npm/_logs/2026-02-07T23_10_26_101Z-debug-0.log
@kilocode/cli:deps:install:  ELIFECYCLE  Command failed with exit code 1.
@kilocode/cli:deps:install: ERROR: command finished with error: command (/build/source/cli) /nix/store/zfd5whrqkb8603v8fkxcfjjmy6zs5yiw-pnpm-10.29.1/bin/pnpm run deps:install exited (1)
@kilocode/cli#deps:install: command (/build/source/cli) /nix/store/zfd5whrqkb8603v8fkxcfjjmy6zs5yiw-pnpm-10.29.1/bin/pnpm run deps:install exited (1)

 Tasks:    11 successful, 12 total
Cached:    0 cached, 12 total
  Time:    2m17.004s
Failed:    @kilocode/cli#deps:install

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)</pre>

prisma_6
<pre>
devDependencies: skipped

Done in 2s using pnpm v10.29.1
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;shell-emulator&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;shell-emulator&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOENT
npm error syscall open
npm error path /build/source/node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc/package.json
npm error errno -2
npm error enoent Could not read package.json: Error: ENOENT: no such file or directory, open &#x27;/build/source/node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc/package.json&#x27;
npm error enoent This is related to npm not being able to find a file.
npm error enoent
npm error A complete log of this run can be found in: /build/tmp.sIfDw1Sahk/.npm/_logs/2026-02-07T23_12_38_857Z-debug-0.log</pre>

prisma_7
<pre>
devDependencies: skipped

Done in 1.4s using pnpm v10.29.1
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;shell-emulator&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;platform&quot;. This will stop working in the next major version of npm.
npm warn Unknown env config &quot;arch&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;shell-emulator&quot;. This will stop working in the next major version of npm.
npm warn Unknown project config &quot;auto-install-peers&quot;. This will stop working in the next major version of npm.
npm error code ENOENT
npm error syscall open
npm error path /build/source/node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc/package.json
npm error errno -2
npm error enoent Could not read package.json: Error: ENOENT: no such file or directory, open &#x27;/build/source/node_modules/.pnpm/@eslint+eslintrc@3.3.0/node_modules/@eslint/eslintrc/package.json&#x27;
npm error enoent This is related to npm not being able to find a file.
npm error enoent
npm error A complete log of this run can be found in: /build/tmp.lF8TCQyBs5/.npm/_logs/2026-02-07T23_12_44_833Z-debug-0.log</pre>

sftool-gui
<pre>node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/browserslist: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/f15k3dpilmiyv6zgpib289rnjykgr1r4-bash-5.3p9/bin/sh&quot;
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
