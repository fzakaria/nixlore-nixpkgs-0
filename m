From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.curl-cffi: 0.15.0 -> 0.16.0; yt-dlp: 2026.07.04 -> 2026.08.19
Date: Thu, 20 Aug 2026 00:10:08 +0000
Message-ID: <554482.c5349537839@nixpkgs.nixlore.dev>
In-Reply-To: <554482@nixpkgs.nixlore.dev>
References: <554482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554482#issuecomment-5349537839
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554482 --checkout commit`
Commit: `c4db6dc61606fcfba5fb1c6cfeba620500ec0b49`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- auto-editor
- minitube
- python313Packages.soundcloud-v2
- python314Packages.soundcloud-v2
- scdl
- spotdl

  :white_check_mark: 139 packages built:

- ani-cli
- bambuddy
- bandcampsync
- beanprice
- bilibili-tui
- bluebubbles
- cai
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
- fava-investor
- ff2mpv
- ff2mpv-go
- flexget
- gallery-dl
- garmin-grafana
- garmindb
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- haruna
- hister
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
- kopuz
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
- music-assistant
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
- python313Packages.beets-ytimport
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.curl-cffi
- python313Packages.fava-investor
- python313Packages.garminconnect
- python313Packages.ha-garmin
- python313Packages.httpx-curl-cffi
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.withings-sync
- python313Packages.yark
- python313Packages.yfinance
- python313Packages.yt-dlp
- python313Packages.yt-dlp-light
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.curl-cffi
- python314Packages.fava-investor
- python314Packages.garminconnect
- python314Packages.ha-garmin
- python314Packages.httpx-curl-cffi
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.withings-sync
- python314Packages.yark
- python314Packages.yfinance
- yt-dlp (python314Packages.yt-dlp)
- yt-dlp-light (python314Packages.yt-dlp-light)
- pytr
- qimgv
- qtgreet
- radiance-vj
- radio-cli
- radioboat
- sharedown
- shira
- simple-live-app
- somafm-cli
- stremio-linux-shell
- subtitleedit
- svp
- switchfin
- szurubooru.server
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- user-scanner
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

Error logs: `x86_64-linux`

auto-editor
<pre>CC: parsejson.nim
CC: json.nim
CC: util/lang.nim
CC: av.nim
CC: media.nim
/build/nimcache/@mav.nim.c: In function &#x27;initEnCtx__ni_u65&#x27;:
/build/nimcache/@mav.nim.c:1428:36: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1428 |                 if (!!(((*codec_p0).sample_fmts == ((enum AVSampleFormat*) NIM_NIL)))) goto LA7_;
      |                                    ^
/build/nimcache/@mav.nim.c:1429:57: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1429 |                 (*encoderCtx_1).sample_fmt = (*codec_p0).sample_fmts[((NI)0)];
      |                                                         ^
/build/nimcache/@mav.nim.c: In function &#x27;addStream__ni_u3080&#x27;:
/build/nimcache/@mav.nim.c:1844:49: error: &#x27;AVCodec&#x27; has no member named &#x27;sample_fmts&#x27;
 1844 |                 (*ctx_1).sample_fmt = (*codec_1).sample_fmts[((NI)0)];
      |                                                 ^
Error: execution of an external compiler program &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -msse4.2 -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/6gy6k7wbhrswdzy7kw0cwnf00lljnjqq-nim-unwrapped-2.2.10/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

minitube
<pre>      |                    ^~~~~~~~
src/main.cpp:94:22: warning: ignoring return value of &#x27;bool QTranslator::load(const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   94 |     qtTranslator.load(QLatin1String(&quot;qt_&quot;) + QLocale::system().name(),
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   95 |                       QLibraryInfo::location(QLibraryInfo::TranslationsPath));
      |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtCore/QtCore:296:
/nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtCore/qtranslator.h:34:24: note: declared here
   34 |     [[nodiscard]] bool load(const QString &amp; filename,
      |                        ^~~~
src/main.cpp:114:20: warning: ignoring return value of &#x27;bool QTranslator::load(const QLocale&amp;, const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  114 |     translator.load(QLocale::system(), QString(), QString(), localeDir);
      |     ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/n3f02b0nsrjsmpcc44dwcky8prgqs97q-qtbase-6.11.1/include/QtCore/qtranslator.h:38:24: note: declared here
   38 |     [[nodiscard]] bool load(const QLocale &amp; locale,
      |                        ^~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

python313Packages.soundcloud-v2
<pre>adding &#x27;soundcloud/resource/response.py&#x27;
adding &#x27;soundcloud/resource/stream.py&#x27;
adding &#x27;soundcloud/resource/track.py&#x27;
adding &#x27;soundcloud/resource/user.py&#x27;
adding &#x27;soundcloud/resource/visuals.py&#x27;
adding &#x27;soundcloud/resource/web_profile.py&#x27;
adding &#x27;soundcloud_v2-1.7.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;soundcloud_v2-1.7.0.dist-info/METADATA&#x27;
adding &#x27;soundcloud_v2-1.7.0.dist-info/WHEEL&#x27;
adding &#x27;soundcloud_v2-1.7.0.dist-info/top_level.txt&#x27;
adding &#x27;soundcloud_v2-1.7.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built soundcloud_v2-1.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for soundcloud_v2-1.7.0-py3-none-any.whl
  - curl-cffi&lt;0.16,&gt;=0.10 not satisfied by version 0.16.0</pre>
