From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add PyQt6.QtWebChannel
Date: Tue, 26 Aug 2025 13:16:57 +0000
Message-ID: <435143.c3224144114@nixpkgs.nixlore.dev>
In-Reply-To: <435143@nixpkgs.nixlore.dev>
References: <435143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435143#issuecomment-3224144114
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435143 --package-regex qt`
Commit: `2dff4ff66c7a885c22729bd373cf2edebe68808d`

---
### `x86_64-linux`

  :fast_forward: 7 packages marked as broken and skipped:

- frescobaldi
- frescobaldi.dist
- python312Packages.orange-widget-base
- python312Packages.orange-widget-base.dist
- python313Packages.orange-widget-base
- python313Packages.orange-widget-base.dist
- tribler

  :x: 33 packages failed to build:

- anki
- anki.dist
- anki.doc
- anki.man
- blockstream-electrs
- cfclient
- cfclient.dist
- electrum
- electrum.dist
- ki
- ki.dist
- manim-slides
- manim-slides.dist
- mnemosyne
- mnemosyne.dist
- opcua-client-gui
- opcua-client-gui.dist
- python312Packages.echo
- python312Packages.echo.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python312Packages.glueviz
- python312Packages.glueviz.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python313Packages.echo
- python313Packages.echo.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist
- python313Packages.glueviz
- python313Packages.glueviz.dist
- python313Packages.pvextractor
- python313Packages.pvextractor.dist

  :white_check_mark: 119 packages built:

- activitywatch
- aw-qt
- aw-qt.dist
- backintime (backintime-qt)
- beeref
- beeref.dist
- blink-qt
- blink-qt.dist
- calibre
- corrscope
- corrscope.dist
- exhibit
- f3d
- f3d.man
- firewalld-gui
- gnss-sdr
- gnuradio
- gnuradioPackages.bladeRF
- gnuradioPackages.fosphor
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- hifiscan
- hifiscan.dist
- hydrus
- hydrus.doc
- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- labelle
- labelle.dist
- lenovo-legion
- lenovo-legion.dist
- leo-editor
- lxqt-panel-profiles
- maestral-gui
- maestral-gui.dist
- meteo-qt
- meteo-qt.dist
- nagstamon
- nagstamon.dist
- nanovna-saver
- nanovna-saver.dist
- openfreebuds
- openfreebuds.dist
- openusd
- polychromatic
- python312Packages.enamlx
- python312Packages.enamlx.dist
- python312Packages.f3d
- python312Packages.f3d.man
- python312Packages.guidata
- python312Packages.guidata.dist
- python312Packages.pglive
- python312Packages.pglive.dist
- python312Packages.plotpy
- python312Packages.plotpy.dist
- python312Packages.pyqt6
- python312Packages.pyqt6-charts
- python312Packages.pyqt6-charts.dist
- python312Packages.pyqt6-webengine
- python312Packages.pyqt6-webengine.dev
- python312Packages.pyqt6-webengine.dist
- python312Packages.pyqt6.dev
- python312Packages.pyqt6.dist
- python312Packages.pyqtgraph
- python312Packages.pyqtgraph.dist
- python312Packages.pythonqwt
- python312Packages.pythonqwt.dist
- python312Packages.qpageview
- python312Packages.qpageview.dist
- python312Packages.qscintilla-qt6
- python312Packages.qscintilla-qt6.dist
- python312Packages.stytra
- python312Packages.stytra.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python313Packages.f3d
- python313Packages.f3d.man
- python313Packages.guidata
- python313Packages.guidata.dist
- python313Packages.pglive
- python313Packages.pglive.dist
- python313Packages.plotpy
- python313Packages.plotpy.dist
- python313Packages.pyqt6
- python313Packages.pyqt6-charts
- python313Packages.pyqt6-charts.dist
- python313Packages.pyqt6-webengine
- python313Packages.pyqt6-webengine.dev
- python313Packages.pyqt6-webengine.dist
- python313Packages.pyqt6.dev
- python313Packages.pyqt6.dist
- python313Packages.pyqtgraph
- python313Packages.pyqtgraph.dist
- python313Packages.pythonqwt
- python313Packages.pythonqwt.dist
- python313Packages.qpageview
- python313Packages.qpageview.dist
- python313Packages.qscintilla-qt6
- python313Packages.qscintilla-qt6.dist
- python313Packages.stytra
- python313Packages.stytra.dist
- qradiolink
- qutebrowser
- qutebrowser.dist
- retext
- retext.dist
- time-decode
- time-decode.dist
- trunk-recorder
- unbook
- veusz
- veusz.dist
- vorta
- vorta.dist
- zapzap
- zapzap.dist

---

Error logs: `x86_64-linux`

anki
<pre>   Compiling prost-derive v0.13.3
   Compiling snafu-derive v0.8.5
   Compiling serde_derive v1.0.217
   Compiling strum_macros v0.26.4
   Compiling regex v1.11.0
   Compiling prost v0.13.3
   Compiling strum v0.26.3
   Compiling snafu v0.8.5
   Compiling prost-types v0.13.3
   Compiling anki_io v0.0.0 (/build/source/rslib/io)
   Compiling serde v1.0.217
   Compiling prost-reflect v0.14.2
   Compiling prost-build v0.13.3
   Compiling anki_proto_gen v0.0.0 (/build/source/rslib/proto_gen)
   Compiling anki_proto v0.0.0 (/build/source/rslib/proto)
    Finished `release` profile [optimized] target(s) in 21.55s
ninja: build stopped: subcommand failed.

Build failed.
</pre>

python312Packages.echo
<pre>@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.11.0
Including all tracked files automatically
setup.py build flags: ''
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/18l19gnl8dq75v6knghbcgkrikmpc0yv-python3-3.12.11/lib/python3.12/tokenize.py", line 457, in open
    buffer = _builtin_open(filename, 'rb')
             ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'</pre>

python313Packages.echo
<pre>Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing setuptoolsBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.11.0
Including all tracked files automatically
setup.py build flags: ''
Traceback (most recent call last):
  File "/build/source/nix_run_setup", line 8, in <module>
    exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
                 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File "/nix/store/iyff8129iampdw13nlfqalzhxy8y1hi9-python3-3.13.6/lib/python3.13/tokenize.py", line 455, in open
    buffer = _builtin_open(filename, 'rb')
FileNotFoundError: [Errno 2] No such file or directory: 'setup.py'</pre>
