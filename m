From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use systemdLibs for desktop and administration tools
Date: Sat, 28 Nov 2026 15:30:35 +0000
Message-ID: <569820.c7241520167@nixpkgs.nixlore.dev>
In-Reply-To: <569820@nixpkgs.nixlore.dev>
References: <569820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569820#issuecomment-7241520167
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 569820`
Commit: `b1e019f9bf4d9d07f8248da59abe5c23e7f1a914`

---
### `x86_64-linux`

  ⏩ 1 package marked as broken and skipped:

- keybase-gui

  ⏩ 3 packages blacklisted:

- tests.writers.data.json
- tests.writers.data.yaml
- tests.writers.data.toml

  ❌ 181 packages failed to build:

- applgrid
- apfelgrid
- budgie-desktop
- budgie-desktop-with-plugins
- budgie-gsettings-overrides
- budgie-analogue-clock-applet
- budgie-user-indicator-redux
- budgie-systemmonitor-applet
- createrepo_c
- dnf5
- doodle
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- dsseries
- budgie-control-center
- enlightenment.ecrire
- enlightenment.ephoto
- enlightenment.evisum
- enlightenment.rage
- durdraw
- enlightenment.enlightenment
- enlightenment.terminology
- epson-201106w
- epson-202101w
- epson-201401w
- epson-inkjet-printer-workforce-840-series
- epson_201207w
- epson_201310w
- epson-workforce-635-nx625-series
- fastfetch
- fastfetch-unwrapped
- epkowa
- febio
- fetch
- febio-studio
- gfal2
- gfal2-util (python314Packages.gfal2-util)
- blink-qt
- gnunet
- gnunet-messenger-cli
- guacamole-server
- hepmc3 (python313Packages.hepmc3, python314Packages.hepmc3)
- git-buildpackage
- intel-ocl
- arcan
- cat9-wrapped
- durden-wrapped
- arcan-wrapped
- arcan-all-wrapped
- libdnf (python314Packages.libdnf)
- libgnunetchat
- libextractor
- lattice-diamond
- libmodulemd (python314Packages.libmodulemd)
- libmamba
- flatpak-builder
- fedpkg
- lomiri.lomiri-indicator-network
- lomiri.lomiri-push-qml
- kdePackages.krdc
- kdePackages.krfb
- mamba-cpp
- microdnf
- micromamba
- mkl
- lomiri.teleports
- megacli
- mkl-gnulibs
- lomiri.lomiri-calendar-app
- ns-3
- lomiri.lomiri-system-settings-unwrapped
- obs-studio-plugins.obs-vnc
- onedrivegui
- perccli
- pipeworld-wrapped
- lomiri.lomiri-system-settings
- postscript-lexmark
- plasticity
- pyprojectize
- prio-wrapped
- lomiri.lomiri
- lomiri.lomiri-session
- python313Packages.gfal2-python
- python313Packages.gfal2-util
- openscap
- python313Packages.libdnf
- python313Packages.dnf4
- python313Packages.dnf-plugins-core
- python313Packages.mkl-service
- python313Packages.libmodulemd
- python313Packages.osc
- python313Packages.root
- python313Packages.libmambapy
- python313Packages.conda-libmamba-solver
- python313Packages.hepdata-converter
- python313Packages.specfile
- python313Packages.rpkg
- python313Packages.xrootd
- python314Packages.conda-libmamba-solver
- python314Packages.dnf4
- python314Packages.conda
- python314Packages.fsspec-xrootd
- python314Packages.gfal2-python
- python314Packages.hepdata-converter
- python314Packages.libmambapy
- python314Packages.mkl-service
- python313Packages.fsspec-xrootd
- python314Packages.root
- python313Packages.conda
- python314Packages.rucio
- python314Packages.xrootd
- python313Packages.rucio
- realvnc-vnc-viewer
- root
- rpm-ostree
- python313Packages.emerge
- python314Packages.emerge
- scaleft
- rsyslog
- rucio
- snowsql
- storcli
- storcli2
- taler-challenger
- taler-exchange
- taler-mdb
- taler-merchant
- taler-sync
- taler-twister
- tana
- rivet (python314Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.rivet
- python314Packages.snakemake-storage-plugin-xrootd
- herwig
- hydra
- tests.dotnet.use-dotnet-from-env.use-dotnet-path-env
- tests.replaceVars.replaceVars.succeeds
- tests.replaceVars.replaceVars.succeeds-with-exemption
- tests.replaceVars.replaceVarsWith.succeeds
- tests.replaceVars.replaceVarsWith.succeeds-with-exemption
- tests.substitute.legacySingleArg
- tests.substitute.legacySingleReplace
- tests.substitute.legacyString
- tests.substitute.legacyVar
- tests.substitute.substitutions
- tests.testers.testEqualContents.emptyFileAndDir
- tests.testers.testEqualContents.equalDir
- tests.testers.testEqualContents.equalExe
- tests.dotnet.final-attrs.override-has-no-effect
- tests.dotnet.structured-attrs.check-output
- tests.testers.testEqualContents.nonExistentPath
- tests.dotnet.use-dotnet-from-env.fallback
- tests.testers.testEqualContents.fileDiff
- tests.testers.testEqualContents.fileMissing
- tests.dotnet.final-attrs.check-output
- tests.testers.testEqualContents.unequalExe
- tests.testers.testEqualContents.unequalExeInDir
- tests.dotnet.final-attrs.output-matches-const
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths
- tests.dotnet.use-dotnet-from-env.use-dotnet-root-env
- tests.trivial-builders.symlinkJoin.symlinkJoin
- tests.trivial-builders.symlinkJoin.symlinkJoin-structured-attrs
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-not-directories
- tsm-client
- tests.dotnet.final-attrs.override-modifies-output
- vk-messenger
- tests.trivial-builders.symlinkJoin.symlinkJoin-strip-paths-skip-missing
- tsm-client-withGui
- xarcan
- utsushi-networkscan
- yoda-with-root
- yandex-disk
- xfitter
- vdrPlugins.xineliboutput
- thepeg
- scap-security-guide
- wemeet
- diffoscope
- sideswap
- clevis

  ✅ 43 packages built:

- ananicy-cpp
- bfscripts
- appgate-sdp
- apkg
- budgie-session
- clair
- dell-530cdn
- collectl
- dtrx
- enlightenment.efl
- epm
- fcgiwrap
- diffoscopeMinimal
- gutenprint-bin
- kmsvnc
- libsolv
- libvncserver
- liblogging
- intune-portal
- nice-dcv-client
- oddjob
- ofono
- onedrive
- perlPackages.RPM2 (perl5Packages.RPM2)
- plocate
- modem-manager-gui
- multivnc
- netplan
- python313Packages.rpm
- python314Packages.osc
- python314Packages.rpkg
- rpm (python314Packages.rpm)
- python314Packages.specfile
- reframe
- remmina
- rpmextract
- runapp
- shoreline
- tdnf
- x11vnc
- xrootd
- xdg-desktop-portal-umbriel
- xrdp

---

Error logs: `x86_64-linux`

guacamole-server
<pre>make[3]: Nothing to be done for &#x27;all&#x27;.
make[3]: Leaving directory &#x27;/build/source/src/common-ssh/tests&#x27;
make[2]: Leaving directory &#x27;/build/source/src/common-ssh&#x27;
Making all in src/terminal
make[2]: Entering directory &#x27;/build/source/src/terminal&#x27;
Making all in .
make[3]: Entering directory &#x27;/build/source/src/terminal&#x27;
  CC       libguac_terminal_la-buffer.lo
  CC       libguac_terminal_la-char-mappings.lo
  CC       libguac_terminal_la-color-scheme.lo
  CC       libguac_terminal_la-common.lo
  CC       libguac_terminal_la-display.lo
  CC       libguac_terminal_la-named-colors.lo
  CC       libguac_terminal_la-palette.lo
  CC       libguac_terminal_la-scrollbar.lo
  CC       libguac_terminal_la-select.lo
  CC       libguac_terminal_la-selection-point.lo
  CC       libguac_terminal_la-terminal.lo
  CC       libguac_terminal_la-terminal-handlers.lo
  CC       libguac_terminal_la-terminal-stdin-stream.lo</pre>

libextractor
<pre>shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_dvi.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_elf.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_it.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_man.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_nsf.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_nsfe.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_ps.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_real.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_riff.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_s3m.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_sid.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_wav.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_xm.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_exiv2.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_flac.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_ole2.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_gstreamer.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_thumbnailgtk.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_jpeg.so
shrinking /nix/store/88ds5yifj4jrq2km69bcajwbc7nqpjj7-libextractor-1.13/lib/libextractor/libextractor_mime.so</pre>

libmodulemd
<pre>Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-index.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-index-merger.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream-v1.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream-v2.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-packager-v3.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-profile.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-rpm-map-entry.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-service-level.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-subdocument-info.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-translation.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-translation-entry.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-obsoletes.h to /nix/store/nzfv9msqpypxkzyjcgja67syvdvfp8ss-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/modulemd-validator.1 to /nix/store/iyidn8b8b64bmrbfvckra3m97alp17yw-libmodulemd-2.15.0-man/share/man/man1
Installing /build/source/build/meson-private/modulemd-2.0.pc to /nix/store/flv94fyvf8hq99n1ky6ryg6wqy05s9l8-libmodulemd-2.15.0/lib/pkgconfig
Installing /build/source/bindings/python/gi/overrides/Modulemd.py to /nix/store/lad0ml7g48l612590s4pc7llfyyrn459-libmodulemd-2.15.0-py/lib/python3.14/site-packages/gi/overrides
Installing symlink pointing to libmodulemd.so.2.15.0 to /nix/store/flv94fyvf8hq99n1ky6ryg6wqy05s9l8-libmodulemd-2.15.0/lib/libmodulemd.so.2
Installing symlink pointing to libmodulemd.so.2 to /nix/store/flv94fyvf8hq99n1ky6ryg6wqy05s9l8-libmodulemd-2.15.0/lib/libmodulemd.so
Running custom install script &#x27;/nix/store/n45zkr96a2m7w5y042sns6vj2wzbblif-meson-1.12.1/bin/meson --internal gtkdoc --sourcedir=/build/source --builddir=/build/source/build --subdir=modulemd --headerdirs=./modulemd --mainfile=modulemd-docs.xml --modulename=modulemd-2.0 --moduleversion= --mode=auto --gtkdoc-scan=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-scan --gtkdoc-scangobj=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-scangobj --gtkdoc-mkdb=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-mkdb --gtkdoc-mkhtml=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-mkhtml --gtkdoc-fixxref=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-fixxref --htmlargs= --scanargs= --scanobjsargs= --gobjects-types-file=/build/source/build/modulemd/modulemd-2.0.types --fixxrefargs=--extra-dir=/nix/store/q827ch42yp02ylb8lmr85g9vqz0fs5gg-glib-2.90.1-devdoc/share/doc/glib-2.0@@--extra-dir=/nix/store/q827ch42yp02ylb8lmr85g9vqz0fs5gg-glib-2.90.1-devdoc/share/doc/gobject-2.0 --mkdbargs= --html-assets= --content-files= --expand-content-files= --ignore-headers= --installdir=modulemd-2.0 --cc=gcc --ld=gcc --cflags=-I/build/source/modulemd/include/modulemd-2.0 -I/build/source/build/modulemd/include/modulemd-2.0 -I/build/source/modulemd/include -I/build/source/build/modulemd/include -I/nix/store/zx7zsmfkdszvk01wfafvi8lg5shcjln9-glib-2.90.1-dev/include -I/nix/store/zx7zsmfkdszvk01wfafvi8lg5shcjln9-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib/glib-2.0/include -D_FILE_OFFSET_BITS=64 -I/nix/store/760i7g6wf79lixhdfpky0pf51xl24ril-rpm-6.1.0-dev/include -I/nix/store/ddz30mdds8zmci07gpdgbd7lb18n9wni-popt-1.19-dev/include -I/nix/store/w8rnlm083pmz1bwyjm8a719749fvqzvg-libyaml-0.2.5-dev/include -Wpointer-arith -Werror=missing-declarations -Wmissing-prototypes -Wstrict-prototypes -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=implicit -Werror=init-self -Werror=main -Werror=missing-braces -Werror=return-type -Werror=array-bounds -Werror=write-strings -D_GNU_SOURCE -DG_LOG_USE_STRUCTURED \&#x27;-DG_LOG_DOMAIN=&quot;libmodulemd&quot;\&#x27; --ldflags=-L/build/source/build/modulemd -Wl,-rpath,/build/source/build/modulemd -lmodulemd -L/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib -lgobject-2.0 -lglib-2.0 -L/nix/store/3yiniw76xb0245sq8l5z1zq5gvfsn42q-rpm-6.1.0/lib -L/nix/store/v6pydhs19nypcdi5152lrk29fd7p6cba-popt-1.19/lib -lrpm -lrpmio -lpopt -L/nix/store/fshnxh4m8v2y646ggv0zavf8zmhmlqsx-libyaml-0.2.5/lib -lyaml&#x27;</pre>

libmamba
<pre>CMake Warning (unused-cli):
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
build flags: -j96 SHELL=/nix/store/1cyiaq51190ixf0i9zs3rk4wqrfcxsvl-bash-5.3p20/bin/bash
[  1%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/repo.cpp.o
[  2%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/queue.cpp.o
[  3%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/solver.cpp.o
[  3%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/solvable.cpp.o
[  4%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/dependency.cpp.o
[  5%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/transaction.cpp.o
[  5%] Building CXX object libmamba/ext/solv-cpp/CMakeFiles/solv-cpp.dir/src/pool.cpp.o</pre>

python313Packages.libmodulemd
<pre>Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-index.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-index-merger.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream-v1.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-module-stream-v2.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-packager-v3.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-profile.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-rpm-map-entry.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-service-level.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-subdocument-info.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-translation.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-translation-entry.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/include/modulemd-2.0/modulemd-obsoletes.h to /nix/store/pzgqylqax2f7xvyp9r6qbfqknj1rikvx-libmodulemd-2.15.0-dev/include/modulemd-2.0
Installing /build/source/modulemd/modulemd-validator.1 to /nix/store/vrva9fv7byghm1h2ywh6i2i3x6dj0bds-libmodulemd-2.15.0-man/share/man/man1
Installing /build/source/build/meson-private/modulemd-2.0.pc to /nix/store/ddzcagxwgf30nga3wjm2d25qz9i04cxi-libmodulemd-2.15.0/lib/pkgconfig
Installing /build/source/bindings/python/gi/overrides/Modulemd.py to /nix/store/imkwzbf94il8wbxr2z473dck7jdxgblm-libmodulemd-2.15.0-py/lib/python3.13/site-packages/gi/overrides
Installing symlink pointing to libmodulemd.so.2.15.0 to /nix/store/ddzcagxwgf30nga3wjm2d25qz9i04cxi-libmodulemd-2.15.0/lib/libmodulemd.so.2
Installing symlink pointing to libmodulemd.so.2 to /nix/store/ddzcagxwgf30nga3wjm2d25qz9i04cxi-libmodulemd-2.15.0/lib/libmodulemd.so
Running custom install script &#x27;/nix/store/n45zkr96a2m7w5y042sns6vj2wzbblif-meson-1.12.1/bin/meson --internal gtkdoc --sourcedir=/build/source --builddir=/build/source/build --subdir=modulemd --headerdirs=./modulemd --mainfile=modulemd-docs.xml --modulename=modulemd-2.0 --moduleversion= --mode=auto --gtkdoc-scan=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-scan --gtkdoc-scangobj=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-scangobj --gtkdoc-mkdb=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-mkdb --gtkdoc-mkhtml=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-mkhtml --gtkdoc-fixxref=/nix/store/3i25f8ms3f0aabw1mi4q70hf7mfl7apk-gtk-doc-1.36.1/bin/gtkdoc-fixxref --htmlargs= --scanargs= --scanobjsargs= --gobjects-types-file=/build/source/build/modulemd/modulemd-2.0.types --fixxrefargs=--extra-dir=/nix/store/q827ch42yp02ylb8lmr85g9vqz0fs5gg-glib-2.90.1-devdoc/share/doc/glib-2.0@@--extra-dir=/nix/store/q827ch42yp02ylb8lmr85g9vqz0fs5gg-glib-2.90.1-devdoc/share/doc/gobject-2.0 --mkdbargs= --html-assets= --content-files= --expand-content-files= --ignore-headers= --installdir=modulemd-2.0 --cc=gcc --ld=gcc --cflags=-I/build/source/modulemd/include/modulemd-2.0 -I/build/source/build/modulemd/include/modulemd-2.0 -I/build/source/modulemd/include -I/build/source/build/modulemd/include -I/nix/store/zx7zsmfkdszvk01wfafvi8lg5shcjln9-glib-2.90.1-dev/include -I/nix/store/zx7zsmfkdszvk01wfafvi8lg5shcjln9-glib-2.90.1-dev/include/glib-2.0 -I/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib/glib-2.0/include -D_FILE_OFFSET_BITS=64 -I/nix/store/760i7g6wf79lixhdfpky0pf51xl24ril-rpm-6.1.0-dev/include -I/nix/store/ddz30mdds8zmci07gpdgbd7lb18n9wni-popt-1.19-dev/include -I/nix/store/w8rnlm083pmz1bwyjm8a719749fvqzvg-libyaml-0.2.5-dev/include -Wpointer-arith -Werror=missing-declarations -Wmissing-prototypes -Wstrict-prototypes -Wuninitialized -Werror=format-security -Werror=format=2 -Werror=implicit -Werror=init-self -Werror=main -Werror=missing-braces -Werror=return-type -Werror=array-bounds -Werror=write-strings -D_GNU_SOURCE -DG_LOG_USE_STRUCTURED \&#x27;-DG_LOG_DOMAIN=&quot;libmodulemd&quot;\&#x27; --ldflags=-L/build/source/build/modulemd -Wl,-rpath,/build/source/build/modulemd -lmodulemd -L/nix/store/72hvf71q0vfmbyms50qgf59cnzabawm9-glib-2.90.1/lib -lgobject-2.0 -lglib-2.0 -L/nix/store/3yiniw76xb0245sq8l5z1zq5gvfsn42q-rpm-6.1.0/lib -L/nix/store/v6pydhs19nypcdi5152lrk29fd7p6cba-popt-1.19/lib -lrpm -lrpmio -lpopt -L/nix/store/fshnxh4m8v2y646ggv0zavf8zmhmlqsx-libyaml-0.2.5/lib -lyaml&#x27;</pre>

python313Packages.specfile
<pre>
tests/unit/test_changelog.py ........................................... [  7%]
                                                                         [  7%]
tests/unit/test_conditions.py .....                                      [  8%]
tests/unit/test_formatter.py ...........                                 [ 10%]
tests/unit/test_guess_packager.py .........                              [ 12%]
tests/unit/test_macro_definitions.py .....                               [ 13%]
tests/unit/test_macros.py ......                                         [ 14%]
tests/unit/test_options.py ..................................            [ 20%]
tests/unit/test_prep.py ...................                              [ 24%]
tests/unit/test_sections.py .................                            [ 27%]
tests/unit/test_sourcelist.py ...                                        [ 27%]
tests/unit/test_sources.py ............................................. [ 35%]
..                                                                       [ 36%]
tests/unit/test_spec_parser.py ....                                      [ 36%]
tests/unit/test_specfile.py ....................                         [ 40%]
tests/unit/test_tags.py ....                                             [ 41%]
tests/unit/test_utils.py .......................................         [ 48%]
tests/unit/test_value_parser.py ........................                 [ 52%]
tests/integration/test_specfile.py ..................................... [ 59%]</pre>

rsyslog
<pre>checking for libnet.h... yes
checking for libnet_init in -lnet... yes
checking for libsystemd &gt;= 209 ... yes
checking for sd_journal_stream_fd_with_namespace... yes
checking for hdfs.h... no
checking for hadoop/hdfs.h... no
checking for rdkafka &gt;= 0.11.0... yes
checking for librdkafka/rdkafka.h... yes
checking for libcurl &gt;= 7.75.0... yes
checking for mongoc2... no
checking for libmongoc-1.0... yes
checking for libczmq &gt;= 4.0.0... yes
checking for libczmq &gt;= 4.0.0... yes
checking for librabbitmq &gt;= 0.2.0... yes
checking for rabbitmq-c/amqp.h... yes
checking for hiredis &gt;= 0.10.1... yes
configure: Not running from git source
checking for rst2man... rst2man
checking that generated files are newer than configure... done
configure: creating ./config.status</pre>

tana
<pre>Running phase: installPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;installPhase&quot;}
Running phase: dropIconThemeCache
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;dropIconThemeCache&quot;}
Running phase: fixupPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;fixupPhase&quot;}
shrinking RPATHs of ELF executables and libraries in /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/Tana
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/chrome-sandbox
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/chrome_crashpad_handler
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/libEGL.so
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/libGLESv2.so
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/libffmpeg.so
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/libvk_swiftshader.so
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/libvulkan.so.1
shrinking /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib/tana/resources/app/build/swift_bridge-NT6IA2S7.node
checking for references to /build/ in /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0...
patching script interpreter paths in /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0
stripping (with command strip and flags -S -p) in /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/lib /nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/bin
substituteStream() in derivation tana-1.520.0: ERROR: pattern Name=tana doesn&#x27;t match anything in file &#x27;/nix/store/mgjdbna5274z1m2pzphpb0rfkv6s4qiv-tana-1.520.0/share/applications/tana.desktop&#x27;</pre>

clevis
<pre>Installing /build/source/src/pins/tang/clevis-encrypt-tang to /nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/bin
Installing /build/source/src/pins/tpm2/clevis-decrypt-tpm2 to /nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/bin
Installing /build/source/src/pins/tpm2/clevis-encrypt-tpm2 to /nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/bin
Installing /build/source/src/clevis-decrypt to /nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/bin
Installing /build/source/src/clevis to /nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/bin

Builder called die: Cannot wrap &#x27;/nix/store/db4fd5v7kms1zspdb067fc5mdvl3z4i8-clevis-24/libexec/clevis-luks-askpass&#x27; because it does not exist
Backtrace:
7 assertExecutable /nix/store/x171hd850bkvk018bdx732xv15cb1a5d-make-shell-wrapper-hook/nix-support/setup-hook
231 wrapProgramShell /nix/store/x171hd850bkvk018bdx732xv15cb1a5d-make-shell-wrapper-hook/nix-support/setup-hook
226 wrapProgram /nix/store/x171hd850bkvk018bdx732xv15cb1a5d-make-shell-wrapper-hook/nix-support/setup-hook
266 _callImplicitHook /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup
280 _eval /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup
219 runHook /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup
105 mesonInstallPhase /nix/store/n45zkr96a2m7w5y042sns6vj2wzbblif-meson-1.12.1/nix-support/setup-hook
1770 runPhase /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup
1825 genericBuild /nix/store/b3yx80389pp7i2f7qpl0yiqgxhj8saj3-stdenv-linux/setup
1 source /nix/store/shkw4qm9qcw5sc5n1k5jznc83ny02r39-default-builder.sh
3 main /nix/store/l622p70vy8k5sh7y5wizi5f2mic6ynpg-source-stdenv.sh
</pre>
