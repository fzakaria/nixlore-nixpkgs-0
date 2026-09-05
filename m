From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.9.5 -> 2.9.6
Date: Sat, 05 Sep 2026 16:29:07 +0000
Message-ID: <557692.c5553189946@nixpkgs.nixlore.dev>
In-Reply-To: <557692@nixpkgs.nixlore.dev>
References: <557692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557692#issuecomment-5553189946
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 557692`
Commit: `63ed98394868811a032166c71b5937f203e7f86d`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- auto-editor
- castero
- minitube

  :white_check_mark: 132 packages built:

- ani-cli
- bluebubbles
- catt
- celluloid
- cine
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
- kopuz
- linux-wallpaperengine
- liquidsoap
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
- music-assistant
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
- python313Packages.mpv
- python313Packages.otter-grader
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python314Packages.beets-ytimport
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.otter-grader
- python314Packages.tubeup
- python314Packages.yark
- python314Packages.yt-dlp
- qimgv
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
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
- spotdl
- stremio-linux-shell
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
- yt-dlp
- ytcc
- ytdl-sub
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

auto-editor
<pre>CC: cache.nim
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
CC: resampler.nim
CC: util/bar.nim
CC: analyze/audio.nim
CC: analyze/motion.nim
Error: execution of an external compiler program &#x27;gcc -c -w -fmax-errors=3 -fno-strict-aliasing -pthread -msse4.2 -I./build/include -fno-signaling-nans -fno-math-errno -fno-trapping-math -fno-signed-zeros -Wno-incompatible-pointer-types -Wno-stringop-overflow -O3 -fno-ident -fno-math-errno   -I/nix/store/lb38l1xkkxaam7dvabqlak4mwsh6hh1f-nim-unwrapped-2.2.10/nim/lib -I/build/source/src -o /build/nimcache/@mav.nim.c.o /build/nimcache/@mav.nim.c&#x27; failed with exit code: 1

build phase failed</pre>

castero
<pre>  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5701 [0x7ffff7ab1681]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xbc [0x7ffff790e4cc]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x48d7 [0x7ffff7ab0857]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at PyObject_Call+0x65 [0x7ffff7910f35]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x4f89 [0x7ffff7ab0f09]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x2be0a7 [0x7ffff7abe0a7]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x10e8ee [0x7ffff790e8ee]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at +0x1ee94e [0x7ffff79ee94e]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xbc [0x7ffff790e4cc]
  Binary file &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x48d7 [0x7ffff7ab0857]
  &lt;truncated rest of calls&gt;

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, charset_normalizer.cd, requests.packages.charset_normalizer.md, requests.packages.chardet.md, requests.packages.charset_normalizer.cd, requests.packages.chardet.cd, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 22)
/nix/store/08l53laxz5d5qqdcvvzjaky80d7jxc0r-pytest-check-hook/nix-support/setup-hook: line 23:   348 Segmentation fault         (core dumped) /nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

minitube
<pre>                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qpointingdevice.h:9,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qeventpoint.h:9,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qevent.h:20,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qtextlayout.h:7,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qabstracttextdocumentlayout.h:9,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/QtGui:6,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtWidgets/QtWidgetsDepends:4,
                 from /nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtWidgets/QtWidgets:3,
                 from src/ytregions.h:24,
                 from src/ytregions.cpp:21:
/nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~
lib/qt-reusable-widgets/iconutils.h: In static member function &#x27;static void IconUtils::setIcon(T*, const char*)&#x27;:
lib/qt-reusable-widgets/iconutils.h:23:46: warning: &#x27;void QGuiApplication::paletteChanged(const QPalette&amp;)&#x27; is deprecated: Handle QEvent::ApplicationPaletteChange instead [8;;https://gcc.gnu.org/onlinedocs/gcc-15.3.0/gcc/Warning-Options.html#index-Wdeprecated-declarations-Wdeprecated-declarations8;;]
   23 |         obj-&gt;connect(qApp, &amp;QGuiApplication::paletteChanged, obj, setObjIcon);
      |                                              ^~~~~~~~~~~~~~
/nix/store/avdsaqd2dw3pnc3j87q7qjli1d6ns0xp-qtbase-6.11.2/include/QtGui/qguiapplication.h:161:89: note: declared here
  161 |     QT_DEPRECATED_VERSION_X_6_0(&quot;Handle QEvent::ApplicationPaletteChange instead&quot;) void paletteChanged(const QPalette &amp;pal);
      |                                                                                         ^~~~~~~~~~~~~~</pre>
