From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pnpm_10: 10.28.0 -> 10.29.2
Date: Thu, 26 Feb 2026 19:27:18 +0000
Message-ID: <494320.c3968728517@nixpkgs.nixlore.dev>
In-Reply-To: <494320@nixpkgs.nixlore.dev>
References: <494320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494320#issuecomment-3968728517
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New new failures.

Tested one of the packages the previous PR broke, `signal-desktop`: GUI opens.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494320`
Commit: `9f9f5b7ffb0645d13cf766a58a103e432e30c43a`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- clipgrab
- stremio

  :x: 24 packages failed to build:

- apache-airflow
- apache-airflow.dist
- documenso
- gitbutler
- kilocode-cli
- mkchromecast
- mkchromecast.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.gradio
- python314Packages.gradio.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist
- qtgreet
- rembg
- rembg.dist
- sftool-gui
- zipline

  :white_check_mark: 265 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- apache-answer
- astro-language-server
- authelia
- auto-editor
- autobrr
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
- cdxgen
- celluloid
- changelogen
- cine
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
- dep-scan
- dep-scan.dist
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
- ghostfolio
- gitea
- gitea.data
- gitify
- gitlab-duo
- goaway
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.custom-sidebar
- home-assistant-custom-lovelace-modules.kiosk-mode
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
- metacubexd
- mgrep
- minitube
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
- peertube
- peertube.cli
- peertube.runner
- persepolis
- photoqt
- picgo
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
- prisma_6
- prisma_7
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.django-filingcabinet
- python313Packages.django-filingcabinet.dist
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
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
- radiance-vj
- radio-cli
- radioboat
- readest
- renovate
- satisfactorymodmanager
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
- stoat-desktop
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
- tuba
- turborepo-remote-cache
- typespec
- umami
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
- zulip

---

Error logs: `x86_64-linux`

documenso
<pre>Validating consistency between /build/source/package-lock.json and /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/package-lock.json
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
1. Set `npmDepsFetcherVersion = 2` (and update `npmDepsHash`)
2. Set `makeCacheWritable = true`
  Note that this won&#x27;t help if npm is complaining about not being able to write to the logs directory -- look above that for the actual error.
3. Set `npmFlags = [ &quot;--legacy-peer-deps&quot; ]`
</pre>

kilocode-cli
<pre>@kilocode/cli:deps:install: npm warn Unknown env config &quot;package-import-method&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;manage-package-manager-versions&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;store-dir&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm warn Unknown global config &quot;package-import-method&quot;. This will stop working in the next major version of npm.
@kilocode/cli:deps:install: npm error Exit handler never called!
@kilocode/cli:deps:install: npm error This is an error with npm itself. Please report this error at:
@kilocode/cli:deps:install: npm error   &lt;https://github.com/npm/cli/issues&gt;
@kilocode/cli:deps:install: npm error A complete log of this run can be found in: /build/tmp.GMsg90TDPA/.npm/_logs/2026-02-26T19_18_54_649Z-debug-0.log
@kilocode/cli:deps:install:  ELIFECYCLE  Command failed with exit code 1.
@kilocode/cli:deps:install: ERROR: command finished with error: command (/build/source/cli) /nix/store/hzfx2jjklyfa3lyrwa0n9h037dnsf1i7-pnpm-10.29.2/bin/pnpm run deps:install exited (1)
@kilocode/cli#deps:install: command (/build/source/cli) /nix/store/hzfx2jjklyfa3lyrwa0n9h037dnsf1i7-pnpm-10.29.2/bin/pnpm run deps:install exited (1)

 Tasks:    11 successful, 12 total
Cached:    0 cached, 12 total
  Time:    3m17.918s
Failed:    @kilocode/cli#deps:install

    ...Finishing writing to cache...
&gt;   ...Finishing writing to cache...
 ERROR  run failed: command  exited (1)</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 6 minutes 20 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.5.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.5.1...OK
Repacking wheel as ./gradio-6.5.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 6 minutes 14 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.5.1-py3-none-any.whl
  - tomlkit&lt;0.14.0,&gt;=0.12.0 not satisfied by version 0.14.0</pre>

sftool-gui
<pre>node_modules/.pnpm/node_modules/.bin/sucrase-node: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/resolve: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/yaml: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/rollup: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/cssesc: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/update-browserslist-db: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/glob: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/he: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/parser: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
node_modules/.pnpm/node_modules/.bin/node-which: interpreter directive changed from &quot;#!/bin/sh&quot; to &quot;/nix/store/2hjsch59amjs3nbgh7ahcfzm2bfwl8zi-bash-5.3p9/bin/sh&quot;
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

zipline
<pre>│
│
│
│
│
│
│
│
│
│
│
│
│
│
│
│
│
│
└─ Failed in 376ms at /build/source/node_modules/.pnpm/sharp@0.34.5/node_modules/sharp
 ELIFECYCLE  Command failed with exit code 1.</pre>
