From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sat, 06 Jun 2026 03:40:20 +0000
Message-ID: <528539.c4637253752@nixpkgs.nixlore.dev>
In-Reply-To: <528539@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#issuecomment-4637253752
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528539`
Commit: `afed865d51f94a49ad5881ebfb2ff6498d5d4301`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- minitube

  :white_check_mark: 134 packages built:

- adl
- ani-cli
- auto-editor
- beanprice
- bilibili-tui
- bluebubbles
- botamusique
- castero
- catt
- celluloid
- cgt-calc
- cine
- clapper
- clapper-enhancers
- cliamp
- cplay-ng
- curseradio
- delfin
- dmlive
- dra-cla
- fava-investor (python313Packages.fava-investor)
- ff2mpv
- ff2mpv-go
- gallery-dl
- garmin-grafana
- garmindb
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- home-assistant-custom-components.garmin_connect
- home-assistant-custom-components.waste_collection_schedule
- hydrus
- hypnotix
- invidtui
- jellyfin-mpv-shim
- jellyfin-tui
- jellytui
- jftui
- kdePackages.audiotube
- kdePackages.kalarm
- kdePackages.plasmatube
- kikoplay
- klipperscreen
- kodiPackages.sendtokodi
- komikku
- linux-wallpaperengine
- liquidsoap
- lollypop
- maigret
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
- owocr
- parabolic
- parrot
- persepolis
- photoqt
- pinchflat
- pipe-viewer
- pipeline
- plex-mpv-shim
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.curl-cffi
- python313Packages.garminconnect
- python313Packages.ha-garmin
- python313Packages.httpx-curl-cffi
- python313Packages.mpv
- python313Packages.soundcloud-v2
- python313Packages.tubeup
- python313Packages.withings-sync
- python313Packages.yark
- python313Packages.yfinance
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.curl-cffi
- python314Packages.fava-investor
- python314Packages.garminconnect
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.mpv
- python314Packages.soundcloud-v2
- python314Packages.tubeup
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- pytr
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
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
- vrcvideocacher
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

minitube
<pre>                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/QtGui:6,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtWidgets/QtWidgets:3,
                 from src/subscriptionimportview.h:4,
                 from src/subscriptionimportview.cpp:1:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>
