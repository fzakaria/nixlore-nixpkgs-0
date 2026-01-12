From: "dav-wolff" <dav-wolff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: karlyriceditor
Date: Mon, 12 Jan 2026 20:01:11 +0000
Message-ID: <479462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479462
X-GitHub-Login: dav-wolff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

`nix run github:NixOS/nixpkgs/nixos-unstable#karlyriceditor`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/317862720

### Relevant log output
```console
Running phase: qmakePrePhase
@nix { "action": "setPhase", "phase": "qmakePrePhase" }
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/y1nj2k38kn3342kbgi5x5rxkl34ywb95-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
QMAKEPATH=/nix/store/6bbk5d6dhq9myqcsmvjd45pm31rzabh5-qtbase-6.10.1-dev:/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1:/nix/store/s4cqpsxkdci2jzdhyqhanb9a48x5jvi1-qtmultimedia-6.10.1-dev:/nix/store/7y3ynz1hwf04yk51igpmkc07piybxq48-qtdeclarative-6.10.1-dev:/nix/store/n3zhcbl2w0y19figgj48lfq3a6p316l6-qtlanguageserver-6.10.1-dev:/nix/store/jslqfpllydw10sgan5gysbv2kas9l9bc-qtshadertools-6.10.1-dev:/nix/store/xa3cr38c4br98rbl61qylid150jkipwd-qtsvg-6.10.1-dev:/nix/store/9qpnp7q1jjwmxdj9ncb4kshpcbsi3j54-qtdeclarative-6.10.1:/nix/store/79g5npwrz4daa4gl9n4jkvgy72kjbqxk-qtquick3d-6.10.1-dev:/nix/store/6i0cv8zfc2hshd9s5gbc4dc4x3hcm6dm-qtmultimedia-6.10.1
qmake PREFIX=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_OUT=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_DEV=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_BIN=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_QML=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2/lib/qt-6/plugins
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Info: creating stash file /build/source/.qmake.stash
qmake: enabled parallel building
qmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j6 SHELL=/nix/store/lw117lsr8d585xs63kx5k233impyrq7q-bash-5.3p3/bin/bash
cd src/ && ( test -e Makefile || /nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/bin/qmake -o Makefile /build/source/src/src.pro PREFIX=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_OUT=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_DEV=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_BIN=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2 NIX_OUTPUT_QML=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2/lib/qt-6/qml NIX_OUTPUT_PLUGIN=/nix/store/4xcx7h9a2xpy1b0cj9wyw8r6rfvwk6gf-karlyriceditor-4.1.2/lib/qt-6/plugins ) && make -f Makefile 
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
make[1]: Entering directory '/build/source/src'
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic mainwindow.ui -o ui_mainwindow.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic wiznewproject_lyrictype.ui -o ui_wiznewproject_lyrictype.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic wiznewproject_intro.ui -o ui_wiznewproject_intro.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic wiznewproject_finish.ui -o ui_wiznewproject_finish.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic wiznewproject_musicfile.ui -o ui_wiznewproject_musicfile.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic playerwidget.ui -o ui_playerwidget.h
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic viewwidget.ui -o ui_viewwidget.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_about.ui -o ui_dialog_about.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_projectsettings.ui -o ui_dialog_projectsettings.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_settings.ui -o ui_dialog_settings.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_selectencoding.ui -o ui_dialog_selectencoding.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic gentlemessagebox.ui -o ui_gentlemessagebox.h
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_export_params.ui -o ui_dialog_export_params.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_encodingprogress.ui -o ui_dialog_encodingprogress.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_testwindow.ui -o ui_dialog_testwindow.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_registration.ui -o ui_dialog_registration.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic dialog_timeadjustment.ui -o ui_dialog_timeadjustment.h
/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/libexec/uic video_profile_dialog.ui -o ui_video_profile_dialog.h
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o main.o main.cpp
Detected locale "C" with character encoding "ANSI_X3.4-1968", which is not UTF-8.
Qt depends on a UTF-8 locale, and has switched to "C.UTF-8" instead.
If this causes problems, reconfigure your locale. See the locale(1) manual
for more information.
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o mediaplayer.o mediaplayer.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o wizard_newproject.o wizard_newproject.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o project.o project.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o playerwidget.o playerwidget.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o playerbutton.o playerbutton.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o editor.o editor.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o settings.o settings.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o viewwidget.o viewwidget.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o testwindow.o testwindow.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o lyrics.o lyrics.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o projectsettings.o projectsettings.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o recentfiles.o recentfiles.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o colorbutton.o colorbutton.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o dialog_selectencoding.o dialog_selectencoding.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o gentlemessagebox.o gentlemessagebox.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o checknewversion.o checknewversion.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o cdgrenderer.o cdgrenderer.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o cdggenerator.o cdggenerator.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o editorhighlighting.o editorhighlighting.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o lyricsrenderer.o lyricsrenderer.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o textrenderer.o textrenderer.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o lyricswidget.o lyricswidget.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o videogenerator.o videogenerator.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o lyricsevents.o lyricsevents.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o background.o background.cpp
[01m[Ktextrenderer.cpp:[m[K In member function '[01m[Kvoid TextRenderer::[01;32m[KsetLyrics[m[K(const Lyrics&)[m[K':
[01m[Ktextrenderer.cpp:148:39:[m[K [01;35m[Kwarning: [m[Kimplicitly-declared '[01m[KLyricsEvents& LyricsEvents::[01;32m[Koperator=[m[K(const LyricsEvents&)[m[K' is deprecated [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/C_002b_002b-Dialect-Options.html#index-Wdeprecated-copy-Wdeprecated-copy]8;;[m[K]
  148 |         m_lyricEvents = lyrics.events([01;35m[K)[m[K;
      |                                       [01;35m[K^[m[K
In file included from [01m[Ktextrenderer.h:27[m[K,
                 from [01m[Ktextrenderer.cpp:24[m[K:
[01m[Klyricsevents.h:35:17:[m[K [01;36m[Knote: [m[Kbecause '[01m[KLyricsEvents[m[K' has user-provided '[01m[KLyricsEvents::[01;32m[KLyricsEvents[m[K(const LyricsEvents&)[m[K'
   35 |                 [01;36m[KLyricsEvents[m[K( const LyricsEvents& );
      |                 [01;36m[K^~~~~~~~~~~~[m[K
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o karaokelyricstextkar.o karaokelyricstextkar.cpp
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o kfn_file_parser.o kfn_file_parser.cpp
In file included from [01m[Kvideogenerator.cpp:25[m[K:
[01m[Kvideogenerator.h:62:9:[m[K [01;31m[Kerror: [m[K'[01m[KQElapsedTimer[m[K' does not name a type; did you mean '[01m[KQBasicTimer[m[K'?
   62 |         [01;31m[KQElapsedTimer[m[K   m_totalRenderTime;
      |         [01;31m[K^~~~~~~~~~~~~[m[K
      |         [32m[KQBasicTimer[m[K
[01m[Kvideogenerator.h:63:9:[m[K [01;31m[Kerror: [m[K'[01m[KQElapsedTimer[m[K' does not name a type; did you mean '[01m[KQBasicTimer[m[K'?
   63 |         [01;31m[KQElapsedTimer[m[K   m_lastImageUpdate;
      |         [01;31m[K^~~~~~~~~~~~~[m[K
      |         [32m[KQBasicTimer[m[K
[01m[Kbackground.cpp:[m[K In member function '[01m[Kvirtual qint64 BackgroundVideo::[01;32m[KdoDraw[m[K(QImage&, qint64)[m[K':
[01m[Kbackground.cpp:109:55:[m[K [01;35m[Kwarning: [m[Kunused parameter '[01m[Ktiming[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-parameter-Wunused-parameter]8;;[m[K]
  109 | qint64 BackgroundVideo::doDraw( QImage& image, [01;35m[Kqint64 timing[m[K )
      |                                                [01;35m[K~~~~~~~^~~~~~[m[K
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o dialog_timeadjustment.o dialog_timeadjustment.cpp
[01m[Kvideogenerator.cpp:[m[K In member function '[01m[Kvoid VideoGenerator::[01;32m[Kgenerate[m[K(PlayerWidget*)[m[K':
[01m[Kvideogenerator.cpp:93:5:[m[K [01;31m[Kerror: [m[K'[01m[Km_lastImageUpdate[m[K' was not declared in this scope
   93 |     [01;31m[Km_lastImageUpdate[m[K.start();
      |     [01;31m[K^~~~~~~~~~~~~~~~~[m[K
g++ -c -pipe -O2 -Wall -Wextra -fPIC -D_REENTRANT -DQT_NO_DEBUG -DQT_WIDGETS_LIB -DQT_GUI_LIB -DQT_NETWORK_LIB -DQT_CORE_LIB -I. -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include -I/nix/store/j359ndglk11v5j47ra66lc1vxlk2dbjw-glib-2.86.3-dev/include/glib-2.0 -I/nix/store/f7rcazhd826xlcz43il4vafv28888cgj-glib-2.86.3/lib/glib-2.0/include -I/nix/store/8jqvmlacfnfishwsqaz5nkajqjixag0q-gstreamer-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/1vp4xsxhv2s3vscwkiljwk151r62prb8-gst-plugins-base-1.26.5-dev/include/gstreamer-1.0 -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtWidgets -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtGui -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtNetwork -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/include/QtCore -I. -I. -I/nix/store/jq8mka96cq81mfzm4svzmbalna8asqfn-qtbase-6.10.1/mkspecs/linux-g++ -o util.o util.cpp
[01m[Kvideogenerator.cpp:94:5:[m[K [01;31m[Kerror: [m[K'[01m[Km_totalRenderTime[m[K' was not declared in this scope; did you mean '[01m[Km_totalTime[m[K'?
   94 |     [01;31m[Km_totalRenderTime[m[K.start();
      |     [01;31m[K^~~~~~~~~~~~~~~~~[m[K
      |     [32m[Km_totalTime[m[K
[01m[Kvideogenerator.cpp:[m[K In lambda function:
[01m[Kvideogenerator.cpp:128:46:[m[K [01;31m[Kerror: [m[K'[01m[Km_lastImageUpdate[m[K' is not captured
  128 |                                         if ( [01;31m[Km_lastImageUpdate[m[K.elapsed() > 450 )
      |                                              [01;31m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Kvideogenerator.cpp:116:65:[m[K [01;36m[Knote: [m[Kthe lambda has no capture-default
  116 |                                     [this, widget, lyricrenderer[01;36m[K][m[K ( qint64 timing ) -> const QImage {
      |                                                                 [01;36m[K^[m[K
[01m[Kvideogenerator.cpp:93:5:[m[K [01;36m[Knote: [m[K'[01m[K<typeprefixerror>m_lastImageUpdate[m[K' declared here
   93 |     [01;36m[Km_lastImageUpdate[m[K.start();
      |     [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Kvideogenerator.cpp:130:45:[m[K [01;31m[Kerror: [m[K'[01m[Km_lastImageUpdate[m[K' is not captured
  130 |                                             [01;31m[Km_lastImageUpdate[m[K.restart();
      |                                             [01;31m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Kvideogenerator.cpp:116:65:[m[K [01;36m[Knote: [m[Kthe lambda has no capture-default
  116 |                                     [this, widget, lyricrenderer[01;36m[K][m[K ( qint64 timing ) -> const QImage {
      |                                                                 [01;36m[K^[m[K
[01m[Kvideogenerator.cpp:93:5:[m[K [01;36m[Knote: [m[K'[01m[K<typeprefixerror>m_lastImageUpdate[m[K' declared here
   93 |     [01;36m[Km_lastImageUpdate[m[K.start();
      |     [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[01m[Kvideogenerator.cpp:[m[K In member function '[01m[Kvoid VideoGenerator::[01;32m[KupdateProgress[m[K()[m[K':
[01m[Kvideogenerator.cpp:190:28:[m[K [01;31m[Kerror: [m[K'[01m[Km_totalRenderTime[m[K' was not declared in this scope; did you mean '[01m[Km_totalTime[m[K'?
  190 |     unsigned int elapsed = [01;31m[Km_totalRenderTime[m[K.elapsed() / 1000;
      |                            [01;31m[K^~~~~~~~~~~~~~~~~[m[K
      |                            [32m[Km_totalTime[m[K
make[1]: *** [Makefile:1425: videogenerator.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory '/build/source/src'
make: *** [Makefile:47: sub-src-make_first] Error 2
```
### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.63, NixOS, 26.05 (Yarara), 26.05.20260105.9f0c42f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2+2`
 - nixpkgs: `/nix/store/j9y3z49ap8s1s2pc75k5inisp9n6dqcv-source`

### Notify maintainers

@DPDmancul

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/479462
