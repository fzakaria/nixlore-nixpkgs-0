From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: build librusty_v8 from source
Date: Sat, 21 Mar 2026 09:41:10 +0000
Message-ID: <489526.c4102959122@nixpkgs.nixlore.dev>
In-Reply-To: <489526@nixpkgs.nixlore.dev>
References: <489526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489526#issuecomment-4102959122
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 489526`
Commit: `b0bf86008cf16a645eea8bc373772e534ad6b5e3`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- castero
- castero.dist
- qtgreet
- rstudio
- rstudioWrapper
- sharedown
- stremio-linux-shell
- ytdownloader

  :white_check_mark: 169 packages built:

- adl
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
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- cplay-ng.dist
- curseradio
- curseradio.dist
- delfin
- deno
- dmlive
- dra-cla
- era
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
- hydrus
- hydrus.doc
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
- linux-wallpaperengine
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
- mopidy-youtube
- mopidy-youtube.dist
- mov-cli
- mov-cli.dist
- mpc-qt
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- nixpkgs-manual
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
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp.dist
- qimgv
- quarto
- quartoMinimal
- radiance-vj
- radio-cli
- radioboat
- rstudio-server
- rstudioServerWrapper
- scdl
- scdl.dist
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- subtitleedit
- svp
- switchfin
- szurubooru.server
- szurubooru.server.dist
- tartube-yt-dlp
- tartube-yt-dlp.dist
- tests.home-assistant-component-tests.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- vimPlugins.ddc-filter-matcher_head
- vimPlugins.ddc-filter-sorter_rank
- vimPlugins.ddc-fuzzy
- vimPlugins.ddc-source-around
- vimPlugins.ddc-source-file
- vimPlugins.ddc-source-lsp
- vimPlugins.ddc-ui-native
- vimPlugins.ddc-ui-pum
- vimPlugins.ddc-vim
- vimPlugins.denops-vim
- vimPlugins.peek-nvim
- vimPlugins.vim-pluto
- windmill
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-linux`

castero
<pre>      ~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    File &quot;/build/source/castero/menus/episodemenu.py&quot;, line 100, in _request_source_episodes
      self.display()
      ~~~~~~~~~~~~^^
    File &quot;/build/source/castero/menu.py&quot;, line 169, in display
      items = self._items
              ^^^^^^^^^^^
    File &quot;/build/source/castero/menus/episodemenu.py&quot;, line 35, in _items
      &quot;attr&quot;: curses.color_pair(5) if episode.played else curses.A_NORMAL,
              ~~~~~~~~~~~~~~~~~^^^
  _curses.error: must call initscr() first

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_perspective_simple.py::test_perspective_simple_input_keys - IndexError: tuple index out of range
=========== 1 failed, 227 passed, 6 deselected, 63 warnings in 4.23s ===========</pre>

stremio-linux-shell
<pre>Using versionCheckHook
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/cb6125pws1142nv0wpniwz422h9ndcmp-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
applying patch /nix/store/1j6dwi75q57gp9hyf4lsr4ggik1q4flb-allow-local-network-access.patch
patching file src/webview/app/mod.rs
applying patch /nix/store/jxg3wc9jic28cryv1q96s29p50h9n4wl-fix-getshaderinfolog-call.patch
patching file src/shared/renderer/utils.rs
applying patch /nix/store/xgf1780qcifmsm7svvrxrxa8ka829vi0-better-server-path.patch
patching file src/config.rs
substituteInPlace called without any files to operate on (files must come before options!)</pre>
