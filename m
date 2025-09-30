From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libiio: fix build on Darwin
Date: Tue, 30 Sep 2025 08:54:00 +0000
Message-ID: <447351.c3350765783@nixpkgs.nixlore.dev>
In-Reply-To: <447351@nixpkgs.nixlore.dev>
References: <447351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447351#issuecomment-3350765783
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447351`
Commit: `35eb4bc001483266f917485a6fc3ee32d5f7938b`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- sdrangel
- welle-io

  :white_check_mark: 27 packages built:

- cubicsdr
- dump1090-fa
- gnuradio
- gnuradioMinimal
- gnuradioPackages.lora_sdr
- gnuradioPackages.lora_sdr.dev
- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev
- gqrx (gqrx-portaudio)
- gqrx-gr-audio
- libad9361
- libiio
- libiio.dev
- libiio.lib
- libiio.python (python313Packages.libiio, python313Packages.libiio.dev, python313Packages.libiio.lib, python313Packages.libiio.python)
- python312Packages.libiio (python312Packages.libiio.dev, python312Packages.libiio.lib, python312Packages.libiio.python)
- python312Packages.soapysdr-with-plugins
- python313Packages.soapysdr-with-plugins
- rtl_433
- sdrpp
- sigdigger
- soapyplutosdr
- soapysdr-with-plugins
- suscan
- trunk-recorder
- urh
- urh.dist

---

Error logs: `aarch64-darwin`

sdrangel
<pre>ld: warning: ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
dylib (/nix/store/kpnrq772sdvd67qz0f0adfpxhra6f1lq-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
[3653/3851] Linking CXX shared module lib/plugins/libdemodrtty.dylib
ld: warning: dylib (/nix/store/24ia7znsskffi87g3irll9q5dq6h0kpv-qtwebsockets-6.9.2/lib/QtWebSockets.framework/Versions/A/QtWebSockets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtOpenGLWidgets.framework/Versions/A/QtOpenGLWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtWidgets.framework/Versions/A/QtWidgets) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/xs17w43lklg1bv1gfvg7vi4xzkp65ypz-qtmultimedia-6.9.2/lib/QtMultimedia.framework/Versions/A/QtMultimedia) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/kpnrq772sdvd67qz0f0adfpxhra6f1lq-qtpositioning-6.9.2/lib/QtPositioning.framework/Versions/A/QtPositioning) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtNetwork.framework/Versions/A/QtNetwork) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtOpenGL.framework/Versions/A/QtOpenGL) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/21ww58mvvayd8asxkfddahkkgadp2g6h-qtscxml-6.9.2/lib/QtStateMachine.framework/Versions/A/QtStateMachine) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtGui.framework/Versions/A/QtGui) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtDBus.framework/Versions/A/QtDBus) was built for newer macOS version (12.0) than being linked (11.3)
ld: warning: dylib (/nix/store/a9aq909fc6ymnawnk877qcs4gklzm1c1-qtbase-6.9.2/lib/QtCore.framework/Versions/A/QtCore) was built for newer macOS version (12.0) than being linked (11.3)
[3654/3851] Building CXX object pluginssrv/samplesink/usrpoutput/CMakeFiles/outputusrpsrv.dir/usrpoutputthread.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[3655/3851] Building CXX object pluginssrv/samplesink/soapysdroutput/CMakeFiles/outputsoapysdrsrv.dir/soapysdroutputthread.cpp.o
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
ninja: build stopped: subcommand failed.</pre>

welle-io
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;glibPreInstallPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
install flags: -j10 SHELL=/nix/store/k385hp16fsc8llfacr3phmmwnlfymdrz-bash-5.3p3/bin/bash gsettingsschemadir=/nix/store/0sr4m3cm5c7pm51vzx4jisfk696di8nn-welle-io-2.7/share/gsettings-schemas/welle-io-2.7/glib-2.0/schemas/ install
[  1%] Built target welle-cli_autogen_timestamp_deps
[  1%] Built target welle-io_qmlimportscan
[  1%] Built target welle-io_autogen_timestamp_deps
[  2%] Built target welle-cli_autogen
[  3%] Built target welle-io_autogen
[ 50%] Built target welle-cli
[100%] Built target welle-io
Install the project...
-- Install configuration: &quot;Release&quot;
-- Installing: /Applications/welle-io.app
CMake Error at cmake_install.cmake:49 (file):
  file INSTALL cannot make directory &quot;/Applications/welle-io.app&quot;: Permission
  denied.

make: *** [Makefile:100: install] Error 1</pre>
