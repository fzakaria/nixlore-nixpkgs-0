From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curl-cffi: 0.14.0 -> 0.15.0
Date: Sat, 13 Jun 2026 06:50:24 +0000
Message-ID: <528539.c4697788733@nixpkgs.nixlore.dev>
In-Reply-To: <528539@nixpkgs.nixlore.dev>
References: <528539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528539#issuecomment-4697788733
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528539`
Commit: `4985af20df0af9470bfbbab6dfe994e7d84bbaac`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- minitube

  :white_check_mark: 135 packages built:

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
- losange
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
<pre>      |                    ^~~~~~~~
src/main.cpp:94:22: warning: ignoring return value of &#x27;bool QTranslator::load(const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   94 |     qtTranslator.load(QLatin1String(&quot;qt_&quot;) + QLocale::system().name(),
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   95 |                       QLibraryInfo::location(QLibraryInfo::TranslationsPath));
      |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/QtCore:296:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qtranslator.h:34:24: note: declared here
   34 |     [[nodiscard]] bool load(const QString &amp; filename,
      |                        ^~~~
src/main.cpp:114:20: warning: ignoring return value of &#x27;bool QTranslator::load(const QLocale&amp;, const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  114 |     translator.load(QLocale::system(), QString(), QString(), localeDir);
      |     ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qtranslator.h:38:24: note: declared here
   38 |     [[nodiscard]] bool load(const QLocale &amp; locale,
      |                        ^~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>
