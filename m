From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] deno: 2.8.3 -> 2.9.2
Date: Thu, 09 Jul 2026 14:14:39 +0000
Message-ID: <539847.c4925960443@nixpkgs.nixlore.dev>
In-Reply-To: <539847@nixpkgs.nixlore.dev>
References: <539847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539847#issuecomment-4925960443
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some other unrelated dependencies (R, mono, gtk4, streamlink, qt-* stuff, whisper-cpp, python3.14-sqlalchemy, terminal-notifier) are currently failing on aarch64-darwin, hence all these build failures...

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539847`
Commit: `10df7b2f78bffb66320bffd1538c40f5e808cc4d`

---
### `aarch64-darwin`

  :fast_forward: 1 package marked as broken and skipped:

- mpc-qt

  :x: 41 packages failed to build:

- ani-cli
- auto-editor
- cliamp
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- hydrus
- invidtui
- jellyfin-tui
- jellytui
- mealie
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mov-cli
- mpv
- persepolis
- pinchflat
- pipe-viewer
- previewqt
- python313Packages.mpv
- python314Packages.mpv
- quarto
- radio-cli
- radioboat
- rstudio
- rstudioWrapper
- somafm-cli
- subtitleedit
- switchfin
- szurubooru.server
- tomato-c
- video-downloader
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

  :white_check_mark: 42 packages built:

- catt
- deno
- era
- gallery-dl
- gleam
- gpodder
- kodiPackages.sendtokodi
- mkchromecast
- moodle-dl
- mpvScripts.mpv-playlistmanager
- parrot
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.tubeup
- python314Packages.yark
- yt-dlp (python314Packages.yt-dlp)
- quartoMinimal
- scdl
- shira
- spotdl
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
- yewtube
- ytcc
- ytdl-sub
- ytdownloader
- ytmdl

---

cliamp
<pre>ok  	cliamp/external/soundcloud	0.383s
ok  	cliamp/external/spotify	0.359s
ok  	cliamp/external/ytmusic	0.383s
ok  	cliamp/history	0.471s
ok  	cliamp/internal/appdir	0.296s
ok  	cliamp/internal/appmeta	0.287s
ok  	cliamp/internal/browser	0.290s
ok  	cliamp/internal/embyapi	0.329s
ok  	cliamp/internal/fileutil	0.268s
ok  	cliamp/internal/fuzzy	0.266s
ok  	cliamp/internal/httpclient	0.313s
ok  	cliamp/internal/playback	0.264s
ok  	cliamp/internal/resume	0.272s
ok  	cliamp/internal/sshurl	0.288s
ok  	cliamp/internal/tomlutil	0.290s
--- FAIL: TestServerMultipleRequestsSameConnection (0.00s)
    client_test.go:189: NewServer: ipc: listen: listen unix /nix/var/nix/b/1jkyncjrpgispx2k4061dgpq9n/TestServerMultipleRequestsSameConnection149345558/001/cliamp.sock: bind: invalid argument
FAIL
FAIL	cliamp/ipc	0.406s
FAIL</pre>
