From: "ninelore" <ninelore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 12:09:15 +0000
Message-ID: <554611.c5355666764@nixpkgs.nixlore.dev>
In-Reply-To: <554611@nixpkgs.nixlore.dev>
References: <554611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554611#issuecomment-5355666764
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554611`
Commit: `d4cf021012da02b797394a32e04d6af728de57b6`

---
### `x86_64-linux`

  :x: 69 packages failed to build:

- auto-editor
- bilibili-tui
- bluebubbles
- castero
- catt
- cine
- clapper
- clapper-enhancers
- delfin
- dmlive
- gpodder
- haruna
- hydrus
- jellyfin-mpv-shim
- jellyfin-tui
- kdePackages.audiotube
- kdePackages.kalarm
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- kopuz
- linux-wallpaperengine
- lollypop
- losange
- mealie
- memento
- minitube
- mkchromecast
- moodle-dl
- mopidy-youtube
- mpc-qt
- music-assistant
- persepolis
- photoqt
- pinchflat
- pipeline
- plex-mpv-shim
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.tubeup
- python313Packages.yark
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- qimgv
- qtgreet
- radiance-vj
- scdl
- sharedown
- shira
- simple-live-app
- spotdl
- stremio-linux-shell
- svp
- szurubooru.server
- tests.home-assistant-components.media_extractor
- tuba
- varia
- vidcutter
- vrcvideocacher
- wtwitch
- yewtube
- youtube-tui
- ytcc
- ytdl-sub
- ytmdl
- ytui-music

  :white_check_mark: 46 packages built:

- ani-cli
- celluloid
- cliamp
- cplay-ng
- curseradio
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gonic
- gophertube
- gtk-pipe-viewer
- hister
- hypnotix
- invidtui
- jellytui
- jftui
- kdePackages.plasmatube
- liquidsoap
- monophony
- mov-cli
- mpv
- mpv-handler
- mpvScripts.mpv-playlistmanager
- mpvpaper
- parabolic
- parrot
- pipe-viewer
- previewqt
- python313Packages.mpv
- python313Packages.yt-dlp
- python313Packages.yt-dlp-light
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- radio-cli
- radioboat
- somafm-cli
- subtitleedit
- switchfin
- tartube-yt-dlp
- tomato-c
- video-downloader
- yt-dlp
- yt-dlp-light
- ytdownloader
- ytfzf

---

minitube
<pre>      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~
src/downloadview.cpp: In member function &#x27;virtual void DownloadView::showEvent(QShowEvent*)&#x27;:
src/downloadview.cpp:68:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   68 | void DownloadView::showEvent(QShowEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~
src/downloadview.cpp: In member function &#x27;virtual void DownloadView::hideEvent(QHideEvent*)&#x27;:
src/downloadview.cpp:75:42: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
   75 | void DownloadView::hideEvent(QHideEvent *event) {
      |                              ~~~~~~~~~~~~^~~~~</pre>

ytui-music
<pre>20 |         widgets::{
21 |             self, Block, BorderType, Borders, Cell, Gauge, List, ListItem, ListState, Paragraph,
   |                                               ^^^^
22 |             Row, Table, TableState, Tabs, Widget,
   |                                     ^^^^  ^^^^^^

warning: use of deprecated struct `ratatui::text::Spans`: Use `ratatui::text::Line` instead
  --&gt; front-end/src/ui/utils.rs:83:26
   |
83 |         let text = text::Spans::from(vec![
   |                          ^^^^^
   |
   = note: `#[warn(deprecated)]` on by default

warning: use of deprecated tuple struct `ratatui::text::Spans`: Use `ratatui::text::Line` instead
  --&gt; front-end/src/ui/mod.rs:19:28
   |
19 |         text::{self, Span, Spans, Text},
   |                            ^^^^^
</pre>
