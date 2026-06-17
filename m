From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer-unwrapped: 2026-06-01 -> 2026-06-15
Date: Wed, 17 Jun 2026 02:13:31 +0000
Message-ID: <530088.c4725282135@nixpkgs.nixlore.dev>
In-Reply-To: <530088@nixpkgs.nixlore.dev>
References: <530088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530088#issuecomment-4725282135
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530088`
Commit: `913133b2f2a935cb5b59300010f50fdfbb8d3f4c`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- castero
- cine
- hydrus
- jellyfin-mpv-shim
- klipperscreen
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
- catt
- celluloid
- clapper
- clapper-enhancers
- cliamp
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
- liquidsoap
- lollypop
- losange
- mealie
- memento
- mkchromecast
- monophony
- moodle-dl
- mopidy-youtube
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
- rust-analyzer
- rust-analyzer-unwrapped
- scdl
- sharedown
- shira
- simple-live-app
- somafm-cli
- spotdl
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vimPlugins.YouCompleteMe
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
- vscode-extensions.rust-lang.rust-analyzer
- windmill
- wtwitch
- ycmd
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

minitube
<pre>src/downloadlistview.cpp: In member function &#x27;bool DownloadListView::isHoveringPlayIcon(QMouseEvent*)&#x27;:
src/downloadlistview.cpp:77:27: warning: &#x27;int QMouseEvent::x() const&#x27; is deprecated: Use position() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   77 |     const int x = event-&gt;x() - itemRect.x() - buttonRect.x();
      |                   ~~~~~~~~^~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qtextlayout.h:7,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/downloadlistview.h:24,
                 from src/downloadlistview.cpp:21:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qevent.h:227:16: note: declared here
  227 |     inline int x() const { return qRound(position().x()); }
      |                ^
src/downloadlistview.cpp:78:27: warning: &#x27;int QMouseEvent::y() const&#x27; is deprecated: Use position() [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   78 |     const int y = event-&gt;y() - itemRect.y() - buttonRect.y();
      |                   ~~~~~~~~^~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qevent.h:229:16: note: declared here
  229 |     inline int y() const { return qRound(position().y()); }
      |                ^</pre>

python313Packages.mpv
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
======================== 1 failed, 46 passed in 49.85s =========================</pre>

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
======================== 1 failed, 46 passed in 47.01s =========================</pre>
