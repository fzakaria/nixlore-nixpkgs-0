From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] pnpm_10: 10.33.4 -> 10.34.0
Date: Fri, 26 Jun 2026 21:07:05 +0000
Message-ID: <527932.r4582770501@nixpkgs.nixlore.dev>
In-Reply-To: <527932@nixpkgs.nixlore.dev>
References: <527932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527932#pullrequestreview-4582770501
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

No new failures

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 527932`
Commit: `d46fd9cd08eaa1d1bd0c2fcdd4f9339e1bc10216`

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
- python314Packages.smolagents
- python314Packages.txtai
- rembg
- stoat-desktop

  :white_check_mark: 228 packages built:

- adl
- agent-browser
- ani-cli
- apache-airflow
- apache-answer
- astro-language-server
- auto-editor
- bash-language-server
- bilibili-tui
- bluebubbles
- botamusique
- bumpp
- castero
- catt
- cdxgen
- celluloid
- changelogen
- chiri
- cine
- clapper
- clapper-enhancers
- claude-code-router
- cliamp
- concurrently
- context7-mcp
- conventional-changelog-cli
- cplay-ng
- cspell
- ctx7
- curseradio
- delfin
- deltachat-desktop
- deltachat-tauri
- dep-scan
- dmlive
- dra-cla
- element-call
- element-desktop
- en-croissant
- equicord
- fedistar
- ff2mpv
- ff2mpv-go
- filebrowser
- fmd-server
- froide
- froide-govplan
- gale
- gallery-dl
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
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- kilocode-cli
- klipperscreen
- kodiPackages.sendtokodi
- linkwarden
- linux-wallpaperengine
- liquidsoap
- lollypop
- losange
- mcporter
- mealie
- memento
- memos
- metacubexd
- mgrep
- mkchromecast
- modrinth-app
- modrinth-app-unwrapped
- monophony
- moodle-dl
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
- ni
- nrm
- oxfmt
- oxlint
- paperless-ngx
- papra
- parabolic
- parrot
- pawn-appetit
- peertube
- persepolis
- photoqt
- picgo
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- pnpm_10
- pocket-id
- postcss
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
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- python314Packages.yt-dlp-ejs
- python314Packages.yt-dlp-light
- qimgv
- qtgreet
- quantframe
- radiance-vj
- radio-cli
- radioboat
- readest
- renovate
- rolldown
- rquickshare
- rsshub
- satisfactorymodmanager
- scdl
- seerr
- session-desktop
- sftool-gui
- sharedown
- sharkey
- shira
- shoko-webui
- shopify-cli
- simple-live-app
- skills
- slidev-cli
- somafm-cli
- sparkle
- spotdl
- spotiflac
- stremio-linux-shell
- sub-store
- sub-store-frontend
- subtitleedit
- svelte-check
- svelte-language-server
- svp
- switchfin
- szurubooru.server
- tabularis
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tests.pnpm.pnpm-empty-lockfile
- tomato-c
- tsx
- tuba
- turborepo-remote-cache
- typespec
- umami
- varia
- vencord
- vencord-web-extension
- vidcutter
- video-downloader
- vitejs
- vrcvideocacher
- vscode-extensions.eamodio.gitlens
- vscode-extensions.oxc.oxc-vscode
- vscode-extensions.rooveterinaryinc.roo-cline
- vue-language-server
- weaver
- webcord-vencord
- webeep-sync
- woodpecker-server
- wrangler
- wtwitch
- yewtube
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
npm error node-pre-gyp ERR! System Linux 6.18.36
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
buildPhase completed in 5 minutes 55 seconds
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
buildPhase completed in 5 minutes 56 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-6.9.0-py3-none-any.whl
  - starlette&lt;1.0,&gt;=0.40.0 not satisfied by version 1.1.0</pre>

stoat-desktop
<pre>  a
  t
  i
  o
  n
[2
  m[2
  2m[2
  m[2
  2m a
  k
  e
  t
  a
  r
  g
  e
  t
  s
</pre>

Reviewed-by: gepbird <gepbird@users.noreply.github.com>
