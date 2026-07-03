From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] pnpmConfigHook: add support for __structuredAttrs = true
Date: Fri, 03 Jul 2026 09:47:43 +0000
Message-ID: <530524.c4874939712@nixpkgs.nixlore.dev>
In-Reply-To: <530524@nixpkgs.nixlore.dev>
References: <530524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530524#issuecomment-4874939712
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530524`
Commit: `d2091012930a05ad0aec80cf4b196d1e1fb48b09`

---
### `x86_64-linux`

  :x: 14 packages failed to build:

- discourse
- discourseAllPlugins
- documenso
- gui-for-clash
- gui-for-singbox
- minitube
- python313Packages.gradio
- python313Packages.smolagents
- python313Packages.txtai
- python314Packages.gradio
- python314Packages.mpv
- python314Packages.smolagents
- python314Packages.txtai
- rembg

  :white_check_mark: 319 packages built:

- adl
- agent-browser
- ani-cli
- aonsoku
- apache-airflow
- apache-answer
- artalk
- astro-language-server
- authelia
- auto-editor
- autobrr
- autoprefixer
- backrest
- bash-language-server
- bat-extras.prettybat
- bilibili-tui
- bluebubbles
- bluesky-pds
- botamusique
- bumpp
- caddyfile-language-server
- castero
- catt
- cdxgen
- celluloid
- changelogen
- chiri
- cine
- clapper
- clapper-enhancers
- clash-verge-rev
- claude-code-router
- cliamp
- coc-cmake
- concurrently
- context7-mcp
- conventional-changelog-cli
- cplay-ng
- cspell
- ctx7
- curseradio
- daed
- deadlock-mod-manager
- delfin
- deltachat-desktop
- deltachat-tauri
- dep-scan
- dmlive
- dokieli
- dorion
- dra-cla
- element-call
- element-desktop
- element-web (element-web-unwrapped)
- emmet-language-server
- en-croissant
- equicord
- etherpad-lite
- fedistar
- feishin
- ff2mpv
- ff2mpv-go
- filebrowser
- firezone-gui-client
- firezone-server (firezone-server-domain)
- firezone-server-api
- firezone-server-web
- flood
- fmd-server
- folo
- froide
- froide-govplan
- gale
- gallery-dl
- garage-webui
- ghostfolio
- gitbutler
- gitea
- gitlab-duo
- goaway
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- headplane
- heroic
- heroic-unwrapped
- home-assistant-custom-lovelace-modules.atomic-calendar-revive
- home-assistant-custom-lovelace-modules.custom-sidebar
- home-assistant-custom-lovelace-modules.kiosk-mode
- home-assistant-matter-hub
- homebox
- homepage-dashboard
- homer
- hydrus
- hypnotix
- immich
- immich-cli
- immich-kiosk
- invidtui
- it-tools
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- jxscout
- karakeep
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- kilocode-cli
- klipperscreen
- kodiPackages.sendtokodi
- lemmy-ui
- lessc
- linkwarden
- linux-wallpaperengine
- liquidsoap
- lollypop
- losange
- mcporter
- mealie
- memento
- memos
- meshtastic-web
- metacubexd
- mgrep
- misskey
- mkchromecast
- modrinth-app
- modrinth-app-unwrapped
- monophony
- moodle-dl
- moonfire-nvr
- moonlight
- mopidy-youtube
- motrix-next
- mov-cli
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- n8n
- n8n-nodes-evolution-api
- nezha
- nezha-theme-user
- ni
- nrm
- ocis
- openlist
- openspec
- overlayed
- oxfmt
- oxlint
- paperless-ngx
- papra
- parabolic
- parca
- parrot
- pawn-appetit
- pear-desktop
- peertube
- persepolis
- pgrok
- photoqt
- picgo
- pinchflat
- pipe-viewer
- piped
- pipeline
- plex-mpv-shim
- pnpmConfigHook
- pocket-id
- podman-desktop
- porn-vault
- postcss
- prettier
- previewqt
- prisma_6
- prisma_7
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.django-filingcabinet
- python313Packages.gradio-client
- python313Packages.gradio-pdf
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- python313Packages.yt-dlp-ejs
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.django-filingcabinet
- python314Packages.gradio-client
- python314Packages.gradio-pdf
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- quantframe
- qui
- radiance-vj
- radio-cli
- radioboat
- readest
- remark42
- renovate
- rmfakecloud
- rolldown
- rquickshare
- rsshub
- satisfactorymodmanager
- scdl
- seerr
- serve
- session-desktop
- sftool-gui
- shadcn
- sharedown
- sharkey
- shira
- shoko-webui
- shopify-cli
- signal-desktop
- simple-live-app
- siyuan
- sketchybar-app-font
- skills
- slidev-cli
- slimevr
- somafm-cli
- splayer
- spotdl
- spotiflac
- stoat-desktop
- stremio-linux-shell
- stylelint-lsp
- styx
- sub-store
- sub-store-frontend
- subtitleedit
- svelte-check
- svelte-language-server
- svp
- switchfin
- synchrony
- syncyomi
- szurubooru.server
- tabby-agent
- tabularis
- tailwindcss-language-server
- taler-challenger
- taler-mdb
- taler-merchant
- taler-sync
- taler-wallet-core
- tartube-yt-dlp
- taze
- teleport (teleport_18)
- teleport_17
- tests.home-assistant-components.media_extractor
- tests.pnpm.pnpm-empty-lockfile
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v3
- tests.pnpm.pnpm_11_v4
- texlyre
- textlint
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
- video-downloader
- vikunja
- vimPlugins.coc-cmake
- vimPlugins.nvim-vtsls
- vitejs
- voicevox
- vrcvideocacher
- vscode-extensions.eamodio.gitlens
- vscode-extensions.oxc.oxc-vscode
- vscode-extensions.rooveterinaryinc.roo-cline
- vtsls
- vue-language-server
- wealthfolio
- weaver
- webcord-vencord
- webeep-sync
- woodpecker-server
- wox
- wrangler
- wtwitch
- yewtube
- your_spotify
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music
- zammad
- zashboard
- zenn-cli
- zigbee2mqtt
- zipline
- zulip

---

Error logs: `x86_64-linux`

documenso
<pre>npm error gyp ERR! cwd /build/source/node_modules/canvas
npm error gyp ERR! node -v v24.16.0
npm error gyp ERR! node-gyp -v v12.3.0
npm error gyp ERR! $npm_package_name canvas
npm error gyp ERR! $npm_package_version 2.11.2
npm error gyp ERR! not ok
npm error node-pre-gyp ERR! build error
npm error node-pre-gyp ERR! stack Error: Failed to execute &#x27;/nix/store/scl9b1j2vsl07pp54ahy455232ka7bz5-nodejs-slim-24.16.0/bin/node /nix/store/d92cn3k9m5jbbyaysn723bk7vmaxnb47-nodejs-slim-24.16.0-npm/lib/node_modules/npm/node_modules/node-gyp/bin/node-gyp.js build --fallback-to-build --update-binary --module=/build/source/node_modules/canvas/build/Release/canvas.node --module_name=canvas --module_path=/build/source/node_modules/canvas/build/Release --napi_version=10 --node_abi_napi=napi --napi_build_version=0 --node_napi_label=node-v137&#x27; (1)
npm error node-pre-gyp ERR! stack     at ChildProcess.&lt;anonymous&gt; (/build/source/node_modules/@mapbox/node-pre-gyp/lib/util/compile.js:89:23)
npm error node-pre-gyp ERR! stack     at ChildProcess.emit (node:events:509:28)
npm error node-pre-gyp ERR! stack     at maybeClose (node:internal/child_process:1124:16)
npm error node-pre-gyp ERR! stack     at ChildProcess._handle.onexit (node:internal/child_process:306:5)
npm error node-pre-gyp ERR! System Linux 6.18.37
npm error node-pre-gyp ERR! command &quot;/nix/store/scl9b1j2vsl07pp54ahy455232ka7bz5-nodejs-slim-24.16.0/bin/node&quot; &quot;/build/source/node_modules/.bin/node-pre-gyp&quot; &quot;install&quot; &quot;--fallback-to-build&quot; &quot;--update-binary&quot;
npm error node-pre-gyp ERR! cwd /build/source/node_modules/canvas
npm error node-pre-gyp ERR! node -v v24.16.0
npm error node-pre-gyp ERR! node-pre-gyp -v v1.0.11
npm error node-pre-gyp ERR! not ok
npm error Log files were not written due to an error writing to the directory: /nix/store/m4d0hckndwadljinshlbzmbfcbz8xcmg-documenso-1.12.6-npm-deps/_logs
npm error You can rerun the command with `--loglevel=verbose` to see the logs in your terminal</pre>

minitube
<pre>                 from /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtGui/QtGui:6,
                 from /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtWidgets/QtWidgets:3,
                 from src/subscriptionimportview.h:4,
                 from src/subscriptionimportview.cpp:1:
/nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/b1zm7dq5gf2593fmk575wgr0nvr2ngld-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

python313Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 7 minutes 24 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python314Packages.gradio
<pre>js/multimodaltextbox -&gt; dist
js/core -&gt; dist
js/navbar -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-6.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gradio-6.9.0...OK
Repacking wheel as ./gradio-6.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 7 minutes 17 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

python314Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 1 failed, 46 passed in 115.43s (0:01:55) ===================</pre>
