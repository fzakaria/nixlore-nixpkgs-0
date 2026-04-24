From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.12 -> 2.7.13
Date: Fri, 24 Apr 2026 12:17:38 +0000
Message-ID: <512734.c4313069194@nixpkgs.nixlore.dev>
In-Reply-To: <512734@nixpkgs.nixlore.dev>
References: <512734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512734#issuecomment-4313069194
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512734`
Commit: `1e4e7754c7a77161b885876e8331644c3bc0633b`

---
### `x86_64-linux`

  :fast_forward: 3 packages marked as broken and skipped:

- clipgrab
- rstudio
- rstudioWrapper

  :x: 2 packages failed to build:

- castero
- castero.dist

  :white_check_mark: 161 packages built:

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
- qtgreet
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
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- vidcutter.dist
- video-downloader
- vrcvideocacher
- windmill
- wtwitch
- yewtube
- yewtube.dist
- youtube-tui
- ytcc
- ytcc.dist
- ytdl-sub
- ytdl-sub.dist
- ytdownloader
- ytfzf
- ytmdl
- ytmdl.dist
- ytui-music

---

Error logs: `x86_64-linux`

castero
<pre>
Thread 0x00007ffff437c6c0 (most recent call first):
  File &quot;/nix/store/sf4bxkv1iqw6l3xqg3hwjyhrq3lydpmn-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 36 in acquire_with_timeout
  File &quot;/nix/store/sf4bxkv1iqw6l3xqg3hwjyhrq3lydpmn-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 86 in wait
  File &quot;/nix/store/sf4bxkv1iqw6l3xqg3hwjyhrq3lydpmn-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 207 in get
  File &quot;/nix/store/sf4bxkv1iqw6l3xqg3hwjyhrq3lydpmn-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/threadpool.py&quot;, line 195 in run

Thread 0x00007ffff7eb8780 (most recent call first):
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 568 in clean
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 1097 in _handle_rest
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 1060 in _read_inner
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 1052 in _read
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 737 in read
  File &quot;/build/source/castero/config.py&quot;, line 58 in load
  File &quot;/build/source/castero/config.py&quot;, line 43 in __init__
  File &quot;__init__&quot;, line ??? in __init__
  &lt;invalid frame&gt;

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/ksw33i9lj8wfm42da4qnmhrq0iaggfvd-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
