From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rusty-v8: generalize and adopt it for all packages requiring rusty-v8 where feasible
Date: Sun, 21 Jun 2026 20:14:50 +0000
Message-ID: <533935.c4763167574@nixpkgs.nixlore.dev>
In-Reply-To: <533935@nixpkgs.nixlore.dev>
References: <533935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533935#issuecomment-4763167574
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review`
Commit: `f6111480e0aa3aa3cb47de3517fff6e9ae9bf244`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- castero
- cine
- hydrus
- jellyfin-mpv-shim
- klipperscreen
- liquidsoap – the source download fails due to a hash mismatch
- minitube
- plex-mpv-shim
- python313Packages.mpv
- python314Packages.mpv

  :white_check_mark: 125 packages built:

- adl
- ani-cli
- auto-editor
- bluebubbles
- botamusique
- brioche
- catt
- celluloid
- clapper
- clapper-enhancers
- cliamp
- codex
- codex-acp
- cplay-ng
- curseradio
- delfin
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- gleam
- gonic
- goose-cli
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hypnotix
- invidtui
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- kodiPackages.sendtokodi
- linux-wallpaperengine
- lollypop
- losange
- mealie
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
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
- pipeline
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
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
- scdl
- sharedown
- shira
- simple-live-app
- somafm-cli
- spacetimedb
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- t3code
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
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
- vrcvideocacher
- windmill
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- mpc-qt

  :x: 8 packages failed to build:

- cliamp
- hydrus
- jellyfin-mpv-shim – pywebview lacks pyobjc-framework-uniformtypeidentifiers dependency
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- switchfin
- video-downloader

  :white_check_mark: 81 packages built:

- ani-cli
- auto-editor
- botamusique
- brioche
- catt
- codex
- codex-acp
- cplay-ng
- curseradio
- deno
- dmlive
- dra-cla
- era
- ff2mpv
- ff2mpv-go
- gallery-dl
- gleam
- gonic
- goose-cli
- gophertube
- gpodder
- gtk-pipe-viewer
- invidtui
- jellyfin-tui
- jellytui
- kodiPackages.sendtokodi
- mealie
- mkchromecast
- moodle-dl
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- mpvScripts.mpv-playlistmanager
- parrot
- persepolis
- pinchflat
- pipe-viewer
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- yt-dlp (python313Packages.yt-dlp)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- quarto
- quartoMinimal
- radio-cli
- radioboat
- rstudio
- rstudioWrapper
- scdl
- shira
- somafm-cli
- spacetimedb
- spotdl
- subtitleedit
- szurubooru.server
- t3code
- tomato-c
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
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music
