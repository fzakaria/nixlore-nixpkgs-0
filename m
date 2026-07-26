From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt6.qtwebengine: fix on darwin, cleanup
Date: Sun, 26 Jul 2026 17:55:29 +0000
Message-ID: <538261.c5084691274@nixpkgs.nixlore.dev>
In-Reply-To: <538261@nixpkgs.nixlore.dev>
References: <538261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538261#issuecomment-5084691274
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538261`
Commit: `0bcbde019a589ed23b400c8529a2734074fe1f09`

---
### `aarch64-darwin`

  :x: 90 packages failed to build:

- aab
- anki
- ankiAddons.review-heatmap
- beeref
- corrscope
- cutter
- datalab
- electrum
- f3d
- git-cola
- git-credential-email
- git-protonmail
- gnuradio
- gnuradioPackages.lora_sdr
- gnuradioPackages.osmosdr
- golden-cheetah
- hifiscan
- hydrus
- inkcut
- inkscape-extensions.inkcut
- jellyfin-desktop
- qt6.qtwebengine (kdePackages.qtwebengine, qt6Packages.qtwebengine)
- ki
- kitsas
- leo-editor
- lsd2dsl
- manim-slides
- merkaartor
- mnemosyne
- nanovna-saver
- openmotor
- openusd
- optiland
- pageedit
- phantom
- previewqt
- python313Packages.datalab-platform
- python313Packages.echo
- python313Packages.enamlx
- python313Packages.f3d
- python313Packages.glueviz
- python313Packages.guidata
- python313Packages.napari-console
- python313Packages.pglive
- python313Packages.plotpy
- python313Packages.pvextractor
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-webengine
- python313Packages.pyqtgraph
- python313Packages.pythonqwt
- python313Packages.qasync
- python313Packages.qpageview
- python313Packages.qreactor
- python313Packages.qscintilla-qt6
- python313Packages.qtconsole
- python313Packages.sigima
- python313Packages.stytra
- python314Packages.echo
- python314Packages.enamlx
- python314Packages.f3d
- python314Packages.glueviz
- python314Packages.napari-console
- python314Packages.pglive
- python314Packages.pvextractor
- python314Packages.pyqt6
- python314Packages.pyqt6-charts
- python314Packages.pyqt6-webengine
- python314Packages.pyqtgraph
- python314Packages.pythonqwt
- python314Packages.qasync
- python314Packages.qpageview
- python314Packages.qreactor
- python314Packages.qscintilla-qt6
- python314Packages.qtconsole
- python314Packages.stytra
- qgis
- qlog
- qolibri
- qutebrowser
- retext
- sasview
- sigil
- syncthingtray
- tageditor
- time-decode
- trunk-recorder
- uchmviewer
- vtk_9_6
- zeal

  :white_check_mark: 1 package built:

- sdrangel

---

qt6.qtwebengine
<pre>    5 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
&lt;command line&gt;:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
1 warning generated.
[314/3055] CXX obj/third_party/perfetto/src/protozero/protoc_plugin/cppgen_plugin/cppgen_plugin.o
Warning: supplying the --target arm64-apple-macos != arm64-apple-darwin argument to a nix-wrapped compiler may not work correctly - cc-wrapper is currently not designed with multi-target compilers in mind. You may want to use an un-wrapped compiler instead.
In file included from &lt;built-in&gt;:544:
&lt;command line&gt;:7:9: warning: &#x27;_LIBCPP_HARDENING_MODE&#x27; macro redefined [-Wmacro-redefined]
    7 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_NONE
      |         ^
&lt;command line&gt;:1:9: note: previous definition is here
    1 | #define _LIBCPP_HARDENING_MODE _LIBCPP_HARDENING_MODE_FAST
      |         ^
1 warning generated.
ninja: build stopped: subcommand failed.
FAILED: [code=1] src/pdf/Release/arm64/QtPdf.stamp src/pdf/Release/arm64/QtPdf /nix/store/wll5pf6fghbkpzxr3w71q3x5h0zrnjx2-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64/QtPdf.stamp /nix/store/wll5pf6fghbkpzxr3w71q3x5h0zrnjx2-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64/QtPdf
cd /nix/store/wll5pf6fghbkpzxr3w71q3x5h0zrnjx2-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf &amp;&amp; /nix/store/ba8scm0c59vbzbnpsbi3qp3cnyfphz8p-cmake-4.3.4/bin/cmake -E env NODEJS_EXECUTABLE=/nix/store/65mlrm3ha0crp7d6rvngsi68lgzi2qlv-nodejs-24.18.0/bin/node /nix/store/959q7v6qsymbivk8fhc4biw5s058dy9g-ninja-1.13.2/bin/ninja -j10 -C /nix/store/wll5pf6fghbkpzxr3w71q3x5h0zrnjx2-qtwebengine-6.11.1/.build/qtwebengine-everywhere-src-6.11.1/build/src/pdf/Release/arm64 QtPdf
ninja: build stopped: subcommand failed.</pre>
