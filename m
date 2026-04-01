From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.4 -> 2.7.9
Date: Wed, 01 Apr 2026 07:17:40 +0000
Message-ID: <504701.c4168056166@nixpkgs.nixlore.dev>
In-Reply-To: <504701@nixpkgs.nixlore.dev>
References: <504701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504701#issuecomment-4168056166
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504701`
Commit: `48f2f03c6949d07b96d9f55f539579a00566199e`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- clipgrab
- rstudio
- rstudioWrapper

  :x: 3 packages failed to build:

- qtgreet
- ytdl-sub
- ytdl-sub.dist

  :white_check_mark: 159 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- castero
- castero.dist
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
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mov-cli
- mov-cli.dist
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
- sharedown
- shira
- shira.dist
- simple-live-app
- simple-live-app.debug
- simple-live-app.pubcache
- somafm-cli
- spotdl
- spotdl.dist
- stremio-linux-shell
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
- windmill
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-linux`

ytdl-sub
<pre>tests/integration/plugins/test_file_convert.py: 16 warnings
tests/integration/plugins/test_filter.py: 16 warnings
tests/integration/plugins/test_music_tags.py: 2 warnings
tests/integration/plugins/test_nfo_tags.py: 16 warnings
tests/integration/plugins/test_output_options.py: 32 warnings
tests/integration/plugins/test_throttle_protection.py: 90 warnings
tests/integration/prebuilt_presets/test_filter_duration.py: 44 warnings
tests/integration/prebuilt_presets/test_filter_keywords.py: 96 warnings
tests/integration/prebuilt_presets/test_tv_show_by_date.py: 232 warnings
tests/integration/prebuilt_presets/test_tv_show_collection.py: 480 warnings
tests/integration/prebuilt_presets/test_url.py: 2 warnings
tests/unit/entries/test_entry.py: 12 warnings
tests/unit/script/functions/test_date_functions.py: 2 warnings
  /nix/store/rwk5pqph2bvi8n0s04gmgb9z6kznb067-ytdl-sub-2026.03.19/lib/python3.13/site-packages/ytdl_sub/script/functions/date_functions.py:13: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return String(datetime.utcfromtimestamp(posix_timestamp.value).strftime(date_format.value))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/cli/test_entrypoint.py::test_subscription_shuffle - assert [&#x27;Rick Astley&#x27;, &#x27;Michael Jackson&#x27;, &quot;Guns N&#x27; Roses&quot;, &#x27;Eric Clapton&#x27;] ...
=== 1 failed, 985 passed, 24 deselected, 1090 warnings in 299.86s (0:04:59) ====</pre>
