From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl-impersonate: 1.4.3 -> 1.5.1
Date: Sat, 21 Mar 2026 18:40:26 +0000
Message-ID: <491089.c4103938242@nixpkgs.nixlore.dev>
In-Reply-To: <491089@nixpkgs.nixlore.dev>
References: <491089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491089#issuecomment-4103938242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `aarch64-linux`

  :fast_forward: 4 packages marked as broken and skipped:

- clipgrab
- sharedown
- stremio
- ytdownloader

  :x: 19 packages failed to build:

- castero
- castero.dist
- cine
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- hydrus
- hydrus.doc
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- klipperscreen
- plex-mpv-shim
- plex-mpv-shim.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- qtgreet

  :white_check_mark: 153 packages built:

- adl
- ani-cli
- anime-downloader
- anime-downloader.dist
- auto-editor
- beanprice
- beanprice.dist
- bilibili-tui
- bluebubbles
- bluebubbles.debug
- bluebubbles.pubcache
- botamusique
- catt
- catt.dist
- celluloid
- cgt-calc
- cgt-calc.dist
- clapper
- clapper-enhancers
- cplay-ng
- cplay-ng.dist
- curl-impersonate
- curl-impersonate.dev
- curseradio
- curseradio.dist
- delfin
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gallery-dl
- gallery-dl.dist
- gonic
- gophertube
- gpodder
- gtk-pipe-viewer
- gtk-pipe-viewer.devdoc
- haruna
- hypnotix
- invidtui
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
- kodiPackages.sendtokodi
- komikku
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
- previewqt
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.bgutil-ytdlp-pot-provider.dist
- python313Packages.curl-cffi
- python313Packages.curl-cffi.dist
- python313Packages.tubeup
- python313Packages.tubeup.dist
- python313Packages.yark
- python313Packages.yark.dist
- python313Packages.yfinance
- python313Packages.yfinance.dist
- yt-dlp (python313Packages.yt-dlp)
- yt-dlp-light (python313Packages.yt-dlp-light)
- yt-dlp-light.dist (python313Packages.yt-dlp-light.dist)
- yt-dlp.dist (python313Packages.yt-dlp.dist)
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.bgutil-ytdlp-pot-provider.dist
- python314Packages.curl-cffi
- python314Packages.curl-cffi.dist
- python314Packages.tubeup
- python314Packages.tubeup.dist
- python314Packages.yark
- python314Packages.yark.dist
- python314Packages.yfinance
- python314Packages.yfinance.dist
- python314Packages.yt-dlp
- python314Packages.yt-dlp-light
- python314Packages.yt-dlp-light.dist
- python314Packages.yt-dlp.dist
- qimgv
- radiance-vj
- radio-cli
- radioboat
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

Error logs: `aarch64-linux`

fava-investor
<pre>/nix/store/5a51map2r1kysw3j8ldw2fwzrj86ip15-python3.13-beancount-3.2.0/lib/python3.13/site-packages/beancount/utils/test_utils.py:329: in assertLines
    self.assertEqual(lines1, lines2, message)
E   AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ------------&#x27;, &#x27;Total    [82 chars].0%&#x27;] != [&#x27;ass[43 chars]-----  --------  ------------&#x27;, &#x27;Total    140,[78 chars].0%&#x27;]
E
E   First differing element 1:
E   &#x27;-----------------  --------  ------------&#x27;
E   &#x27;-------------  --------  ------------&#x27;
E
E     [&#x27;asset_type    amount    percentage&#x27;,
E   -  &#x27;-----------------  --------  ------------&#x27;,
E   ?                ----
E
E   +  &#x27;-------------  --------  ------------&#x27;,
E      &#x27;Total    140,000    100.0%&#x27;,
E      &#x27;equity    140,000    100.0%&#x27;,
E      &#x27;international   140,000    100.0%&#x27;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
========================= 2 failed, 16 passed in 1.76s =========================</pre>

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
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0xfff...
======================== 1 failed, 46 passed in 50.13s =========================</pre>

python314Packages.fava-investor
<pre>/nix/store/gwdavwpc131pc1gaixahnpiaz7wixcdy-python3.14-beancount-3.2.0/lib/python3.14/site-packages/beancount/utils/test_utils.py:329: in assertLines
    self.assertEqual(lines1, lines2, message)
E   AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ------------&#x27;, &#x27;Total    [82 chars].0%&#x27;] != [&#x27;ass[43 chars]-----  --------  ------------&#x27;, &#x27;Total    140,[78 chars].0%&#x27;]
E
E   First differing element 1:
E   &#x27;-----------------  --------  ------------&#x27;
E   &#x27;-------------  --------  ------------&#x27;
E
E     [&#x27;asset_type    amount    percentage&#x27;,
E   -  &#x27;-----------------  --------  ------------&#x27;,
E   ?                ----
E
E   +  &#x27;-------------  --------  ------------&#x27;,
E      &#x27;Total    140,000    100.0%&#x27;,
E      &#x27;equity    140,000    100.0%&#x27;,
E      &#x27;international   140,000    100.0%&#x27;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
========================= 2 failed, 16 passed in 1.69s =========================</pre>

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
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0xfff...
======================== 1 failed, 46 passed in 50.38s =========================</pre>
