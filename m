From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rusty-v8: remove not strictly needed dependencies
Date: Thu, 09 Jul 2026 23:35:49 +0000
Message-ID: <538090.c4930518447@nixpkgs.nixlore.dev>
In-Reply-To: <538090@nixpkgs.nixlore.dev>
References: <538090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538090#issuecomment-4930518447
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538090`
Commit: `12eeb30e1d959f7c7476c9657d2cb4867123db2b`

---
### `x86_64-linux`

  :x: 9 packages failed to build:

- minitube
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- rstudio
- rstudio-server
- rstudioServerWrapper
- rstudioWrapper
- szurubooru.server
- wtwitch
- ytdl-sub

  :white_check_mark: 111 packages built:

- adl
- ani-cli
- auto-editor
- bluebubbles
- castero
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
- python313Packages.bgutil-ytdlp-pot-provider
- python313Packages.mpv
- python313Packages.tubeup
- python313Packages.yark
- python313Packages.yt-dlp
- python314Packages.bgutil-ytdlp-pot-provider
- python314Packages.mpv
- python314Packages.tubeup
- python314Packages.yark
- yt-dlp (python314Packages.yt-dlp)
- qimgv
- qmplay2 (qmplay2-qt6)
- qmplay2-qt5
- qtgreet
- quarto
- quartoMinimal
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
- tartube-yt-dlp
- tests.home-assistant-components.media_extractor
- tomato-c
- tuba
- varia
- vidcutter
- video-downloader
- vrcvideocacher
- windmill
- yewtube
- youtube-tui
- ytcc
- ytdownloader
- ytfzf
- ytmdl
- ytui-music

---

Error logs: `x86_64-linux`

minitube
<pre>      |                    ^~~~~~~~
src/main.cpp:94:22: warning: ignoring return value of &#x27;bool QTranslator::load(const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   94 |     qtTranslator.load(QLatin1String(&quot;qt_&quot;) + QLocale::system().name(),
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   95 |                       QLibraryInfo::location(QLibraryInfo::TranslationsPath));
      |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/include/QtCore/QtCore:296:
/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/include/QtCore/qtranslator.h:34:24: note: declared here
   34 |     [[nodiscard]] bool load(const QString &amp; filename,
      |                        ^~~~
src/main.cpp:114:20: warning: ignoring return value of &#x27;bool QTranslator::load(const QLocale&amp;, const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  114 |     translator.load(QLocale::system(), QString(), QString(), localeDir);
      |     ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/bmxdr74jgv4z0bkkzjhkbmdpy9y3yvvw-qtbase-6.11.1/include/QtCore/qtranslator.h:38:24: note: declared here
   38 |     [[nodiscard]] bool load(const QLocale &amp; locale,
      |                        ^~~~
src/subscriptionimportview.cpp: In member function &#x27;virtual void SubscriptionImportView::showEvent(QShowEvent*)&#x27;:
src/subscriptionimportview.cpp:100:52: warning: unused parameter &#x27;event&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter8;;]
  100 | void SubscriptionImportView::showEvent(QShowEvent *event) {}
      |                                        ~~~~~~~~~~~~^~~~~</pre>

mopidy-youtube
<pre>Check whether the following modules can be imported: mopidy_youtube
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/jxyrvv4gbpnp3ap5iy7wxwl1sg4x2x88-python3-3.14.6/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/2sifcs6wi72k85ks2kqxmyaz00cgn7nj-mopidy-youtube-3.7/lib/python3.14/site-packages/mopidy_youtube/__init__.py&quot;, line 4, in &lt;module&gt;
    import pkg_resources
ModuleNotFoundError: No module named &#x27;pkg_resources&#x27;</pre>

rstudio
<pre>node_modules/sucrase/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sucrase/bin/sucrase-node: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sucrase/bin/sucrase: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/shell-quote/print.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/4xg5iagpkji1b7rb5rjjcfxm6g9wmq32-python3-3.14.6-env/bin/python3&quot;
node_modules/esbuild-windows-64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@mapbox/node-pre-gyp/node_modules/make-dir/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/c8/bin/c8.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@rollup/plugin-commonjs/node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sentence-splitter/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/prebuild-install/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/postcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/jsondiffpatch/bin/jsondiffpatch: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

rstudio-server
<pre>node_modules/crc-32/bin/crc32.njs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sucrase/node_modules/glob/dist/esm/bin.mjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sucrase/bin/sucrase-node: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sucrase/bin/sucrase: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/esbuild-windows-64/bin/esbuild: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@mapbox/node-pre-gyp/node_modules/make-dir/node_modules/semver/bin/semver.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@mapbox/node-pre-gyp/bin/node-pre-gyp: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/c8/bin/c8.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/@rollup/plugin-commonjs/node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/pinyin/bin/pinyin: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/sentence-splitter/bin/cmd.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/resolve/bin/resolve: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/rollup/dist/bin/rollup: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/acorn/bin/acorn: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/prebuild-install/bin.js: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/postcss/node_modules/nanoid/bin/nanoid.cjs: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
node_modules/jsondiffpatch/bin/jsondiffpatch: interpreter directive changed from &quot;#!/usr/bin/env node&quot; to &quot;/nix/store/lnfxdsvvm1srsa9kk94s7jqw06yq1h2d-nodejs-24.18.0/bin/node&quot;
finished yarnConfigHook
/build/source
ln: failed to create symbolic link &#x27;dependencies/dictionaries/ru_RU.aff&#x27;: File exists</pre>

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
  /nix/store/m016al7rffpg34zsls4b74i3rpbv8smi-ytdl-sub-2026.06.23/lib/python3.14/site-packages/ytdl_sub/script/functions/date_functions.py:13: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return String(datetime.utcfromtimestamp(posix_timestamp.value).strftime(date_format.value))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/utils/test_file_handler.py::TestFileHandler::test_directory_exists - AssertionError: assert not True
=== 1 failed, 1003 passed, 24 deselected, 1090 warnings in 255.40s (0:04:15) ===</pre>
