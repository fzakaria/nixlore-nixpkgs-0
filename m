From: "phaer" <hello@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop abbradar
Date: Mon, 28 Jul 2025 11:39:51 +0000
Message-ID: <429059.patch.978931902c68@nixpkgs.nixlore.dev>
In-Reply-To: <429059@nixpkgs.nixlore.dev>
References: <429059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429059/commits/978931902c68b3bc074c5d005bdd3d73c3422e37
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Listed as maintainer for ~170 packages but last commit that made it to
master was 6786ceb in February 2022.

Unresponsive on PRs, such as i.e. #411522
---
 maintainers/maintainer-list.nix                      |  6 ------
 nixos/tests/docker-rootless.nix                      |  2 +-
 pkgs/applications/audio/deadbeef/default.nix         |  2 +-
 pkgs/applications/audio/deadbeef/plugins/mpris2.nix  |  2 +-
 .../applications/display-managers/sddm/unwrapped.nix |  1 -
 pkgs/applications/emulators/kega-fusion/default.nix  |  2 +-
 pkgs/applications/misc/cura/default.nix              |  4 +---
 pkgs/applications/misc/curaengine/default.nix        |  4 +---
 pkgs/applications/misc/openbrf/default.nix           |  2 +-
 .../networking/instant-messengers/gajim/default.nix  |  1 -
 .../pidgin/pidgin-plugins/otr/default.nix            |  2 +-
 .../pidgin/pidgin-plugins/pidgin-latex/default.nix   |  2 +-
 .../science/robotics/sumorobot-manager/default.nix   |  2 +-
 .../rxvt-unicode-plugins/urxvt-perls/default.nix     |  2 +-
 .../rxvt-unicode-plugins/urxvt-tabbedex/default.nix  |  2 +-
 .../window-managers/xmonad/log-applet/default.nix    |  2 +-
 pkgs/by-name/an/android-udev-rules/package.nix       |  2 +-
 pkgs/by-name/av/avidemux/package.nix                 |  2 +-
 pkgs/by-name/bl/blueman/package.nix                  |  2 +-
 pkgs/by-name/bu/bumblebee/package.nix                |  2 +-
 pkgs/by-name/ca/cachefilesd/package.nix              |  2 +-
 pkgs/by-name/cp/cppzmq/package.nix                   |  2 +-
 pkgs/by-name/do/double-conversion/package.nix        |  2 +-
 pkgs/by-name/dr/dropbear/package.nix                 |  2 +-
 pkgs/by-name/ds/dspam/package.nix                    |  2 +-
 pkgs/by-name/ej/ejabberd/package.nix                 |  1 -
 pkgs/by-name/fa/fast-downward/package.nix            |  2 +-
 pkgs/by-name/fo/folly/package.nix                    |  1 -
 pkgs/by-name/fp/fprintd/package.nix                  |  2 +-
 pkgs/by-name/gb/gbenchmark/package.nix               |  2 +-
 pkgs/by-name/go/google-guest-agent/package.nix       |  2 +-
 pkgs/by-name/go/google-guest-configs/package.nix     |  2 +-
 pkgs/by-name/ij/ijs/package.nix                      |  2 +-
 pkgs/by-name/im/imgurbash2/package.nix               |  2 +-
 pkgs/by-name/in/innoextract/package.nix              |  2 +-
 pkgs/by-name/io/ioquake3/package.nix                 |  1 -
 pkgs/by-name/ip/ipopt/package.nix                    |  2 +-
 pkgs/by-name/kr/krita/generic.nix                    |  1 -
 pkgs/by-name/lb/lbzip2/package.nix                   |  2 +-
 pkgs/by-name/li/libaacs/package.nix                  |  2 +-
 pkgs/by-name/li/libbdplus/package.nix                |  2 +-
 pkgs/by-name/li/libbluray/package.nix                |  2 +-
 pkgs/by-name/li/libburn/package.nix                  |  4 +---
 pkgs/by-name/li/libchardet/package.nix               |  2 +-
 pkgs/by-name/li/libfprint/package.nix                |  2 +-
 pkgs/by-name/li/libiberty/package.nix                |  1 -
 pkgs/by-name/li/libisofs/package.nix                 |  4 +---
 pkgs/by-name/li/libtirpc/package.nix                 |  2 +-
 pkgs/by-name/li/libudev0-shim/package.nix            |  2 +-
 pkgs/by-name/li/libvdpau-va-gl/package.nix           |  2 +-
 pkgs/by-name/li/libxls/package.nix                   |  2 +-
 pkgs/by-name/lo/logmein-hamachi/package.nix          |  2 +-
 pkgs/by-name/lt/ltunify/package.nix                  |  2 +-
 pkgs/by-name/m3/m33-linux/package.nix                |  2 +-
 pkgs/by-name/mj/mjpegtools/package.nix               |  2 +-
 pkgs/by-name/mk/mkinitcpio-nfs-utils/package.nix     |  2 +-
 pkgs/by-name/mx/mxnet/package.nix                    |  2 +-
 pkgs/by-name/my/mystem/package.nix                   |  2 +-
 pkgs/by-name/ne/networkmanager-l2tp/package.nix      |  1 -
 pkgs/by-name/nf/nfs-utils/package.nix                |  2 +-
 pkgs/by-name/oc/octoprint/package.nix                |  1 -
 pkgs/by-name/oc/octoprint/plugins.nix                | 12 ++++++------
 pkgs/by-name/od/odroid-xu3-bootloader/package.nix    |  2 +-
 pkgs/by-name/op/opendkim/package.nix                 |  2 +-
 pkgs/by-name/op/openjfx/package.nix                  |  2 +-
 pkgs/by-name/op/openspades/package.nix               |  1 -
 pkgs/by-name/os/osi/package.nix                      |  2 +-
 pkgs/by-name/pa/pacparser/package.nix                |  2 +-
 pkgs/by-name/pa/pam_pgsql/package.nix                |  2 +-
 pkgs/by-name/pa/pamtester/package.nix                |  2 +-
 pkgs/by-name/pa/paprefs/package.nix                  |  2 +-
 pkgs/by-name/pa/pavucontrol/package.nix              |  2 +-
 pkgs/by-name/po/postsrsd/package.nix                 |  2 +-
 pkgs/by-name/pr/primusLib/package.nix                |  2 +-
 pkgs/by-name/pr/prosody-filer/package.nix            |  2 +-
 pkgs/by-name/qp/qpdf/package.nix                     |  2 +-
 pkgs/by-name/rp/rpcbind/package.nix                  |  2 +-
 pkgs/by-name/rp/rpcs3/package.nix                    |  1 -
 pkgs/by-name/rp/rpmextract/package.nix               |  2 +-
 pkgs/by-name/sc/schedtool/package.nix                |  2 +-
 pkgs/by-name/sc/scorched3d/package.nix               |  2 +-
 pkgs/by-name/sd/sdl-jstest/package.nix               |  2 +-
 pkgs/by-name/so/soundfont-fluid/package.nix          |  2 +-
 pkgs/by-name/st/stremio/package.nix                  |  1 -
 pkgs/by-name/sv/svox/package.nix                     |  2 +-
 pkgs/by-name/sw/swarm/package.nix                    |  2 +-
 pkgs/by-name/th/the-powder-toy/package.nix           |  1 -
 pkgs/by-name/th/thermald/package.nix                 |  2 +-
 pkgs/by-name/un/unnethack/package.nix                |  2 +-
 pkgs/by-name/ut/utsushi-networkscan/package.nix      |  2 +-
 pkgs/by-name/uw/uwsgi/package.nix                    |  1 -
 pkgs/by-name/vc/vcg/package.nix                      |  2 +-
 pkgs/by-name/wi/wipe/package.nix                     |  2 +-
 pkgs/by-name/xg/xgboost/package.nix                  |  1 -
 pkgs/by-name/xi/xiccd/package.nix                    |  2 +-
 pkgs/by-name/xi/xits-math/package.nix                |  2 +-
 pkgs/by-name/xl/xl2tpd/package.nix                   |  2 +-
 pkgs/by-name/xl/xlslib/package.nix                   |  2 +-
 pkgs/by-name/ya/yaml-merge/package.nix               |  2 +-
 pkgs/by-name/ye/yed/package.nix                      |  2 +-
 pkgs/by-name/ze/zeroc-ice/package.nix                |  2 +-
 pkgs/data/fonts/emojione/default.nix                 |  2 +-
 .../applications/xfce4-volumed-pulse/default.nix     |  2 +-
 .../development/interpreters/spidermonkey/common.nix |  1 -
 pkgs/development/libraries/dee/default.nix           |  2 +-
 pkgs/development/libraries/qt-5/modules/qtwebkit.nix |  1 -
 .../libraries/qtwebkit-plugins/default.nix           |  2 +-
 pkgs/development/libraries/vc/0.7.nix                |  2 +-
 pkgs/development/libraries/vc/default.nix            |  2 +-
 .../python-modules/awesome-slugify/default.nix       |  2 +-
 pkgs/development/python-modules/chainmap/default.nix |  2 +-
 pkgs/development/python-modules/crc16/default.nix    |  2 +-
 .../development/python-modules/datatable/default.nix |  2 +-
 .../python-modules/flask-assets/default.nix          |  2 +-
 .../python-modules/flask-login/default.nix           |  2 +-
 .../python-modules/flask-principal/default.nix       |  2 +-
 .../python-modules/flask-script/default.nix          |  2 +-
 pkgs/development/python-modules/hmmlearn/default.nix |  2 +-
 pkgs/development/python-modules/libarcus/default.nix |  4 +---
 .../python-modules/libsavitar/default.nix            |  1 -
 pkgs/development/python-modules/mlrose/default.nix   |  2 +-
 pkgs/development/python-modules/nbxmpp/default.nix   |  2 +-
 pkgs/development/python-modules/plyfile/default.nix  |  2 +-
 .../python-modules/pychromecast/default.nix          |  2 +-
 pkgs/development/python-modules/pylru/default.nix    |  2 +-
 .../development/python-modules/pymystem3/default.nix |  2 +-
 pkgs/development/python-modules/pyspf/default.nix    |  2 +-
 .../python-axolotl-curve25519/default.nix            |  2 +-
 .../python-modules/python-axolotl/default.nix        |  2 +-
 .../python-modules/python-pam/default.nix            |  1 -
 .../python-modules/python-uinput/default.nix         |  2 +-
 pkgs/development/python-modules/regex/default.nix    |  2 +-
 pkgs/development/python-modules/sarge/default.nix    |  2 +-
 .../python-modules/sockjs-tornado/default.nix        |  2 +-
 pkgs/development/python-modules/sphfile/default.nix  |  2 +-
 .../tensorboard-data-server/default.nix              |  2 +-
 .../python-modules/tensorboard/default.nix           |  2 +-
 pkgs/development/python-modules/tensorflow/bin.nix   |  4 +---
 .../python-modules/tensorflow/default.nix            |  2 +-
 .../python-modules/typesentry/default.nix            |  2 +-
 pkgs/development/python-modules/uranium/default.nix  |  4 +---
 pkgs/development/python-modules/virtkey/default.nix  |  2 +-
 .../development/python-modules/webassets/default.nix |  2 +-
 .../development/python-modules/zeroc-ice/default.nix |  2 +-
 pkgs/development/python-modules/zeroconf/default.nix |  2 +-
 pkgs/development/python2-modules/scandir/default.nix |  2 +-
 pkgs/games/crawl/default.nix                         |  2 +-
 pkgs/games/doom-ports/slade/default.nix              |  2 +-
 pkgs/games/dwarf-fortress/dfhack/default.nix         |  1 -
 .../games/dwarf-fortress/dwarf-therapist/default.nix |  1 -
 pkgs/games/dwarf-fortress/game.nix                   |  1 -
 pkgs/games/dwarf-fortress/unfuck.nix                 |  1 -
 pkgs/games/nethack/default.nix                       |  2 +-
 pkgs/games/openmw/default.nix                        |  1 -
 pkgs/games/quake3/content/arena.nix                  |  2 +-
 pkgs/games/quake3/content/demo.nix                   |  2 +-
 pkgs/games/quake3/content/pointrelease.nix           |  2 +-
 pkgs/games/warsow/default.nix                        |  1 -
 pkgs/games/warsow/engine.nix                         |  1 -
 pkgs/games/wesnoth/default.nix                       |  1 -
 pkgs/os-specific/linux/bbswitch/default.nix          |  2 +-
 pkgs/os-specific/linux/displaylink/default.nix       |  2 +-
 pkgs/os-specific/linux/nvidia-x11/persistenced.nix   |  2 +-
 pkgs/os-specific/linux/nvidia-x11/settings.nix       |  1 -
 pkgs/servers/mail/spf-engine/default.nix             |  2 +-
 pkgs/servers/mtprotoproxy/default.nix                |  2 +-
 pkgs/servers/nosql/influxdb2/cli.nix                 |  2 +-
 pkgs/servers/nosql/influxdb2/default.nix             |  2 +-
 pkgs/tools/X11/virtualgl/lib.nix                     |  2 +-
 pkgs/tools/misc/grub4dos/default.nix                 |  2 +-
 pkgs/tools/misc/scfbuild/default.nix                 |  2 +-
 pkgs/tools/misc/tlp/default.nix                      |  1 -
 pkgs/tools/networking/openvpn/update-resolv-conf.nix |  2 +-
 pkgs/top-level/perl-packages.nix                     |  3 +--
 174 files changed, 149 insertions(+), 199 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b10c92acaa98..c1f5d62eb6b7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -432,12 +432,6 @@
     name = "Ashish SHUKLA";
     keys = [ { fingerprint = "F682 CDCC 39DC 0FEA E116  20B6 C746 CFA9 E74F A4B0"; } ];
   };
-  abbradar = {
-    email = "ab@fmap.me";
-    github = "abbradar";
-    githubId = 1174810;
-    name = "Nikolay Amiantov";
-  };
   abcsds = {
     email = "abcsds@gmail.com";
     github = "abcsds";
diff --git a/nixos/tests/docker-rootless.nix b/nixos/tests/docker-rootless.nix
index a2e6a52ca13c..c1925bababfa 100644
--- a/nixos/tests/docker-rootless.nix
+++ b/nixos/tests/docker-rootless.nix
@@ -3,7 +3,7 @@
 {
   name = "docker-rootless";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ abbradar ];
+    maintainers = [ ];
   };
 
   nodes = {
diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
index 7393b0c80e74..28e55a7225cb 100644
--- a/pkgs/applications/audio/deadbeef/default.nix
+++ b/pkgs/applications/audio/deadbeef/default.nix
@@ -191,6 +191,6 @@ clangStdenv.mkDerivation {
       "x86_64-linux"
       "i686-linux"
     ];
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/audio/deadbeef/plugins/mpris2.nix b/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
index bb41a6f0f5f4..0b008be7ebc2 100644
--- a/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
+++ b/pkgs/applications/audio/deadbeef/plugins/mpris2.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/DeaDBeeF-Player/deadbeef-mpris2-plugin/";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/display-managers/sddm/unwrapped.nix b/pkgs/applications/display-managers/sddm/unwrapped.nix
index 2e2bb8710280..1081289b5583 100644
--- a/pkgs/applications/display-managers/sddm/unwrapped.nix
+++ b/pkgs/applications/display-managers/sddm/unwrapped.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "QML based X11 display manager";
     homepage = "https://github.com/sddm/sddm";
     maintainers = with maintainers; [
-      abbradar
       ttuegel
       k900
     ];
diff --git a/pkgs/applications/emulators/kega-fusion/default.nix b/pkgs/applications/emulators/kega-fusion/default.nix
index e74e02d9e506..12df94db6f75 100644
--- a/pkgs/applications/emulators/kega-fusion/default.nix
+++ b/pkgs/applications/emulators/kega-fusion/default.nix
@@ -102,7 +102,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Sega SG1000, SC3000, SF7000, Master System, Game Gear, Genesis/Megadrive, SVP, Pico, SegaCD/MegaCD and 32X emulator";
     homepage = "https://www.carpeludum.com/kega-fusion/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfreeRedistributable;
     platforms = [ "i686-linux" ];
diff --git a/pkgs/applications/misc/cura/default.nix b/pkgs/applications/misc/cura/default.nix
index 88f3579753c2..1275693f7895 100644
--- a/pkgs/applications/misc/cura/default.nix
+++ b/pkgs/applications/misc/cura/default.nix
@@ -89,8 +89,6 @@ mkDerivation rec {
     homepage = "https://github.com/Ultimaker/Cura";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/misc/curaengine/default.nix b/pkgs/applications/misc/curaengine/default.nix
index 20a0359c6ebd..39f94f8afa79 100644
--- a/pkgs/applications/misc/curaengine/default.nix
+++ b/pkgs/applications/misc/curaengine/default.nix
@@ -43,9 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/Ultimaker/CuraEngine";
     license = licenses.agpl3Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
     mainProgram = "CuraEngine";
   };
 }
diff --git a/pkgs/applications/misc/openbrf/default.nix b/pkgs/applications/misc/openbrf/default.nix
index bfac320abe8a..6daad96ec869 100644
--- a/pkgs/applications/misc/openbrf/default.nix
+++ b/pkgs/applications/misc/openbrf/default.nix
@@ -77,7 +77,7 @@ mkDerivation {
     description = "Tool to edit resource files (BRF)";
     mainProgram = "openBrf";
     homepage = "https://github.com/cfcohen/openbrf";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.free;
     platforms = platforms.linux;
   };
diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index 1ef204d6ad7e..c36739360cbb 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -141,7 +141,6 @@ python3.pkgs.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       raskin
-      abbradar
       hlad
     ];
     downloadPage = "http://gajim.org/download/";
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
index 912afcc18e15..be7a3f1b7920 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/otr/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     description = "Plugin for Pidgin 2.x which implements OTR Messaging";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
index bdf455ea9ee9..947039a5d9b9 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-latex/default.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation {
     description = "LaTeX rendering plugin for Pidgin IM";
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/science/robotics/sumorobot-manager/default.nix b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
index 226d83b6beda..b729f9246d19 100644
--- a/pkgs/applications/science/robotics/sumorobot-manager/default.nix
+++ b/pkgs/applications/science/robotics/sumorobot-manager/default.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     mainProgram = "sumorobot-manager";
     homepage = "https://www.robokoding.com/kits/sumorobot/sumomanager/";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
index 1055f7ba19c8..88c1a0292116 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-perls/default.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     description = "Perl extensions for the rxvt-unicode terminal emulator";
     homepage = "https://github.com/muennich/urxvt-perls";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
index 0c9eec816abb..da50d1b751ba 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode-plugins/urxvt-tabbedex/default.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Tabbed plugin for rxvt-unicode with many enhancements (mina86's fork)";
     homepage = "https://github.com/mina86/urxvt-tabbedex";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/applications/window-managers/xmonad/log-applet/default.nix b/pkgs/applications/window-managers/xmonad/log-applet/default.nix
index 2d93fa25bd1a..5aaa3ae310c2 100644
--- a/pkgs/applications/window-managers/xmonad/log-applet/default.nix
+++ b/pkgs/applications/window-managers/xmonad/log-applet/default.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     broken = desktopSupport == "gnomeflashback" || desktopSupport == "xfce4";
     description = "Applet that will display XMonad log information (${desktopSupport} version)";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/an/android-udev-rules/package.nix b/pkgs/by-name/an/android-udev-rules/package.nix
index 0feccf16cc1f..4c118124e02b 100644
--- a/pkgs/by-name/an/android-udev-rules/package.nix
+++ b/pkgs/by-name/an/android-udev-rules/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.abbradar ];
+    maintainers = [ ];
     teams = [ lib.teams.android ];
   };
 })
diff --git a/pkgs/by-name/av/avidemux/package.nix b/pkgs/by-name/av/avidemux/package.nix
index 804251f8ab3a..b570d6036af6 100644
--- a/pkgs/by-name/av/avidemux/package.nix
+++ b/pkgs/by-name/av/avidemux/package.nix
@@ -165,7 +165,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     homepage = "http://fixounet.free.fr/avidemux/";
     description = "Free video editor designed for simple video editing tasks";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     # "CPU not supported" errors on AArch64
     platforms = [
       "i686-linux"
diff --git a/pkgs/by-name/bl/blueman/package.nix b/pkgs/by-name/bl/blueman/package.nix
index a446c718fc80..8255698f799d 100644
--- a/pkgs/by-name/bl/blueman/package.nix
+++ b/pkgs/by-name/bl/blueman/package.nix
@@ -99,6 +99,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     changelog = "https://github.com/blueman-project/blueman/releases/tag/${version}";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/bu/bumblebee/package.nix b/pkgs/by-name/bu/bumblebee/package.nix
index 396de3a8e486..4d59f5c5de5d 100644
--- a/pkgs/by-name/bu/bumblebee/package.nix
+++ b/pkgs/by-name/bu/bumblebee/package.nix
@@ -182,7 +182,7 @@ stdenv.mkDerivation rec {
     description = "Daemon for managing Optimus videocards (power-on/off, spawns xservers)";
     homepage = "https://github.com/Bumblebee-Project/Bumblebee";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ca/cachefilesd/package.nix b/pkgs/by-name/ca/cachefilesd/package.nix
index c6e2f2467d57..d2f90e05dc40 100644
--- a/pkgs/by-name/ca/cachefilesd/package.nix
+++ b/pkgs/by-name/ca/cachefilesd/package.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://people.redhat.com/dhowells/fscache/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cp/cppzmq/package.nix b/pkgs/by-name/cp/cppzmq/package.nix
index b3433f72589f..27783daa1418 100644
--- a/pkgs/by-name/cp/cppzmq/package.nix
+++ b/pkgs/by-name/cp/cppzmq/package.nix
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/zeromq/cppzmq";
     license = licenses.bsd2;
     description = "C++ binding for 0MQ";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/do/double-conversion/package.nix b/pkgs/by-name/do/double-conversion/package.nix
index 508a6d576cb2..11e87a0546c0 100644
--- a/pkgs/by-name/do/double-conversion/package.nix
+++ b/pkgs/by-name/do/double-conversion/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/google/double-conversion";
     license = licenses.bsd3;
     platforms = platforms.unix ++ platforms.windows;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dr/dropbear/package.nix b/pkgs/by-name/dr/dropbear/package.nix
index aa787b877641..fb46cd50916f 100644
--- a/pkgs/by-name/dr/dropbear/package.nix
+++ b/pkgs/by-name/dr/dropbear/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     homepage = "https://matt.ucc.asn.au/dropbear/dropbear.html";
     changelog = "https://github.com/mkj/dropbear/raw/DROPBEAR_${version}/CHANGES";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ds/dspam/package.nix b/pkgs/by-name/ds/dspam/package.nix
index 2458bde95bd7..e4fedd60710e 100644
--- a/pkgs/by-name/ds/dspam/package.nix
+++ b/pkgs/by-name/ds/dspam/package.nix
@@ -149,6 +149,6 @@ stdenv.mkDerivation rec {
     description = "Community Driven Antispam Filter";
     license = licenses.agpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
index 18cac7c484c6..fe5759d5ca38 100644
--- a/pkgs/by-name/ej/ejabberd/package.nix
+++ b/pkgs/by-name/ej/ejabberd/package.nix
@@ -222,7 +222,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       sander
-      abbradar
       chuangzhu
       toastal
     ];
diff --git a/pkgs/by-name/fa/fast-downward/package.nix b/pkgs/by-name/fa/fast-downward/package.nix
index 644e75080674..102057098896 100644
--- a/pkgs/by-name/fa/fast-downward/package.nix
+++ b/pkgs/by-name/fa/fast-downward/package.nix
@@ -74,6 +74,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.fast-downward.org/";
     license = licenses.gpl3Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 0d6ab08f0dbd..4589aeac7ed9 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -211,7 +211,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
     maintainers = with lib.maintainers; [
-      abbradar
       pierreis
       emily
       techknowlogick
diff --git a/pkgs/by-name/fp/fprintd/package.nix b/pkgs/by-name/fp/fprintd/package.nix
index 18214fb2cc89..8f30b1437c8b 100644
--- a/pkgs/by-name/fp/fprintd/package.nix
+++ b/pkgs/by-name/fp/fprintd/package.nix
@@ -117,6 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "D-Bus daemon that offers libfprint functionality over the D-Bus interprocess communication bus";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gb/gbenchmark/package.nix b/pkgs/by-name/gb/gbenchmark/package.nix
index f2a3303ee57d..f029c4e0603a 100644
--- a/pkgs/by-name/gb/gbenchmark/package.nix
+++ b/pkgs/by-name/gb/gbenchmark/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/google/benchmark";
     license = licenses.asl20;
     platforms = platforms.linux ++ platforms.darwin ++ platforms.freebsd;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/go/google-guest-agent/package.nix b/pkgs/by-name/go/google-guest-agent/package.nix
index 9c2f5877df70..a732049dd286 100644
--- a/pkgs/by-name/go/google-guest-agent/package.nix
+++ b/pkgs/by-name/go/google-guest-agent/package.nix
@@ -61,7 +61,7 @@ buildGoModule rec {
     homepage = "https://github.com/GoogleCloudPlatform/guest-agent";
     changelog = "https://github.com/GoogleCloudPlatform/guest-agent/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/go/google-guest-configs/package.nix b/pkgs/by-name/go/google-guest-configs/package.nix
index de856f0d0d57..c8d39f859a14 100644
--- a/pkgs/by-name/go/google-guest-configs/package.nix
+++ b/pkgs/by-name/go/google-guest-configs/package.nix
@@ -73,6 +73,6 @@ stdenv.mkDerivation rec {
     description = "Linux Guest Environment for Google Compute Engine";
     license = licenses.asl20;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ij/ijs/package.nix b/pkgs/by-name/ij/ijs/package.nix
index d8f363082df4..0ee5ee45cd82 100644
--- a/pkgs/by-name/ij/ijs/package.nix
+++ b/pkgs/by-name/ij/ijs/package.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation {
     license = licenses.gpl3Plus;
 
     platforms = platforms.all;
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/im/imgurbash2/package.nix b/pkgs/by-name/im/imgurbash2/package.nix
index 10bb01e7690f..64e09892387a 100644
--- a/pkgs/by-name/im/imgurbash2/package.nix
+++ b/pkgs/by-name/im/imgurbash2/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     description = "Shell script that uploads images to imgur";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     homepage = "https://github.com/ram-on/imgurbash2";
     mainProgram = "imgurbash2";
   };
diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 922d4d8d0e19..644c57812260 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     description = "Tool to unpack installers created by Inno Setup";
     homepage = "https://constexpr.org/innoextract/";
     license = licenses.zlib;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
     mainProgram = "innoextract";
   };
diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index 7565199dc9e6..59fcc1e7a882 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -127,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "ioquake3";
     maintainers = with lib.maintainers; [
-      abbradar
       rvolosatovs
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ip/ipopt/package.nix b/pkgs/by-name/ip/ipopt/package.nix
index 13b083cb7eb8..59495c77b3db 100644
--- a/pkgs/by-name/ip/ipopt/package.nix
+++ b/pkgs/by-name/ip/ipopt/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation rec {
     homepage = "https://projects.coin-or.org/Ipopt";
     license = lib.licenses.epl10;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/kr/krita/generic.nix b/pkgs/by-name/kr/krita/generic.nix
index cb34f8c16d24..efbe92621424 100644
--- a/pkgs/by-name/kr/krita/generic.nix
+++ b/pkgs/by-name/kr/krita/generic.nix
@@ -168,7 +168,6 @@ mkDerivation rec {
     description = "Free and open source painting application";
     homepage = "https://krita.org/";
     maintainers = with lib.maintainers; [
-      abbradar
       sifmelcara
       nek0
     ];
diff --git a/pkgs/by-name/lb/lbzip2/package.nix b/pkgs/by-name/lb/lbzip2/package.nix
index b08fa3c46516..795d35089771 100644
--- a/pkgs/by-name/lb/lbzip2/package.nix
+++ b/pkgs/by-name/lb/lbzip2/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/kjn/lbzip2"; # Formerly http://lbzip2.org/
     description = "Parallel bzip2 compression utility";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libaacs/package.nix b/pkgs/by-name/li/libaacs/package.nix
index 656aca8ddfa8..01eacc918a74 100644
--- a/pkgs/by-name/li/libaacs/package.nix
+++ b/pkgs/by-name/li/libaacs/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     description = "Library to access AACS protected Blu-Ray disks";
     mainProgram = "aacs_info";
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/by-name/li/libbdplus/package.nix b/pkgs/by-name/li/libbdplus/package.nix
index c894a07eba1f..65ce5347951a 100644
--- a/pkgs/by-name/li/libbdplus/package.nix
+++ b/pkgs/by-name/li/libbdplus/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.videolan.org/developers/libbdplus.html";
     description = "Library to access BD+ protected Blu-Ray disks";
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = with platforms; unix;
   };
 }
diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index 684c53c62d00..b65ebdf349e3 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.videolan.org/developers/libbluray.html";
     description = "Library to access Blu-Ray disks for video playback";
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libburn/package.nix b/pkgs/by-name/li/libburn/package.nix
index 8eafecde7828..6741cb3e0925 100644
--- a/pkgs/by-name/li/libburn/package.nix
+++ b/pkgs/by-name/li/libburn/package.nix
@@ -45,9 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library by which preformatted data get onto optical media: CD, DVD, BD (Blu-Ray)";
     changelog = "https://dev.lovelyhq.com/libburnia/libburn/src/tag/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
     mainProgram = "cdrskin";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/li/libchardet/package.nix b/pkgs/by-name/li/libchardet/package.nix
index ba922c6f98cf..de4963ccea37 100644
--- a/pkgs/by-name/li/libchardet/package.nix
+++ b/pkgs/by-name/li/libchardet/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     mainProgram = "chardet-config";
     homepage = "ftp://ftp.oops.org/pub/oops/libchardet/index.html";
     license = licenses.mpl11;
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libfprint/package.nix b/pkgs/by-name/li/libfprint/package.nix
index 6e08860d3f3d..501f9042bed9 100644
--- a/pkgs/by-name/li/libfprint/package.nix
+++ b/pkgs/by-name/li/libfprint/package.nix
@@ -94,6 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library designed to make it easy to add support for consumer fingerprint readers";
     license = lib.licenses.lgpl21Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/li/libiberty/package.nix b/pkgs/by-name/li/libiberty/package.nix
index f3d63bdac2e3..8046b08b791a 100644
--- a/pkgs/by-name/li/libiberty/package.nix
+++ b/pkgs/by-name/li/libiberty/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation {
     license = licenses.lgpl2;
     description = "Collection of subroutines used by various GNU programs";
     maintainers = with maintainers; [
-      abbradar
       ericson2314
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/li/libisofs/package.nix b/pkgs/by-name/li/libisofs/package.nix
index 5e6307f2616d..dcb64802ad31 100644
--- a/pkgs/by-name/li/libisofs/package.nix
+++ b/pkgs/by-name/li/libisofs/package.nix
@@ -49,9 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library to create an ISO-9660 filesystem with extensions like RockRidge or Joliet";
     changelog = "https://dev.lovelyhq.com/libburnia/libisofs/src/tag/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libtirpc/package.nix b/pkgs/by-name/li/libtirpc/package.nix
index 95819e42330e..1c18d91862d1 100644
--- a/pkgs/by-name/li/libtirpc/package.nix
+++ b/pkgs/by-name/li/libtirpc/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     description = "Transport-independent Sun RPC implementation (TI-RPC)";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     longDescription = ''
       Currently, NFS commands use the SunRPC routines provided by the
       glibc.  These routines do not support IPv6 addresses.  Ulrich
diff --git a/pkgs/by-name/li/libudev0-shim/package.nix b/pkgs/by-name/li/libudev0-shim/package.nix
index 55f51b8b412d..012c8436b2a1 100644
--- a/pkgs/by-name/li/libudev0-shim/package.nix
+++ b/pkgs/by-name/li/libudev0-shim/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/archlinux/libudev0-shim";
     platforms = platforms.linux;
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 0f035821e476..7741308d9dc1 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation rec {
     description = "VDPAU driver with OpenGL/VAAPI backend";
     license = licenses.lgpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libxls/package.nix b/pkgs/by-name/li/libxls/package.nix
index 50dab3f68365..ab020551d986 100644
--- a/pkgs/by-name/li/libxls/package.nix
+++ b/pkgs/by-name/li/libxls/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     description = "Extract Cell Data From Excel xls files";
     homepage = "https://github.com/libxls/libxls";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "xls2csv";
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/lo/logmein-hamachi/package.nix b/pkgs/by-name/lo/logmein-hamachi/package.nix
index 64e1a06071fd..04e4e30baaac 100644
--- a/pkgs/by-name/lo/logmein-hamachi/package.nix
+++ b/pkgs/by-name/lo/logmein-hamachi/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     changelog = "https://support.logmeininc.com/central/help/whats-new-in-hamachi";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/lt/ltunify/package.nix b/pkgs/by-name/lt/ltunify/package.nix
index d507cf119e32..e4595c1623b3 100644
--- a/pkgs/by-name/lt/ltunify/package.nix
+++ b/pkgs/by-name/lt/ltunify/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://lekensteyn.nl/logitech-unifying.html";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "ltunify";
   };
diff --git a/pkgs/by-name/m3/m33-linux/package.nix b/pkgs/by-name/m3/m33-linux/package.nix
index d95c32297ad7..ff43ccdf154e 100644
--- a/pkgs/by-name/m3/m33-linux/package.nix
+++ b/pkgs/by-name/m3/m33-linux/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation {
     mainProgram = "m33-linux";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mj/mjpegtools/package.nix b/pkgs/by-name/mj/mjpegtools/package.nix
index afdc37a8b839..ad5ad85e729c 100644
--- a/pkgs/by-name/mj/mjpegtools/package.nix
+++ b/pkgs/by-name/mj/mjpegtools/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation rec {
     homepage = "http://mjpeg.sourceforge.net/";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mk/mkinitcpio-nfs-utils/package.nix b/pkgs/by-name/mk/mkinitcpio-nfs-utils/package.nix
index f073053536eb..2dceca860d4f 100644
--- a/pkgs/by-name/mk/mkinitcpio-nfs-utils/package.nix
+++ b/pkgs/by-name/mk/mkinitcpio-nfs-utils/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     description = "ipconfig and nfsmount tools for root on NFS, ported from klibc";
     license = licenses.gpl2Only;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/mx/mxnet/package.nix b/pkgs/by-name/mx/mxnet/package.nix
index 958706e7c6c8..47941595a72a 100644
--- a/pkgs/by-name/mx/mxnet/package.nix
+++ b/pkgs/by-name/mx/mxnet/package.nix
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
     homepage = "https://mxnet.incubator.apache.org/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.asl20;
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/my/mystem/package.nix b/pkgs/by-name/my/mystem/package.nix
index cd7e9bd1ad2b..0d114dab1f12 100644
--- a/pkgs/by-name/my/mystem/package.nix
+++ b/pkgs/by-name/my/mystem/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     homepage = "https://yandex.ru/dev/mystem/";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfreeRedistributable;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "mystem";
   };
diff --git a/pkgs/by-name/ne/networkmanager-l2tp/package.nix b/pkgs/by-name/ne/networkmanager-l2tp/package.nix
index 2e840c03bcf8..ddb1a9ea489d 100644
--- a/pkgs/by-name/ne/networkmanager-l2tp/package.nix
+++ b/pkgs/by-name/ne/networkmanager-l2tp/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/nm-l2tp/network-manager-l2tp";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      abbradar
       obadz
     ];
   };
diff --git a/pkgs/by-name/nf/nfs-utils/package.nix b/pkgs/by-name/nf/nfs-utils/package.nix
index 725267ce727e..25b66292cc63 100644
--- a/pkgs/by-name/nf/nfs-utils/package.nix
+++ b/pkgs/by-name/nf/nfs-utils/package.nix
@@ -195,6 +195,6 @@ stdenv.mkDerivation rec {
     homepage = "https://linux-nfs.org/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index 3d74b0a2e0b8..16f81d840bee 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -231,7 +231,6 @@ let
             mainProgram = "octoprint";
             license = licenses.agpl3Only;
             maintainers = with maintainers; [
-              abbradar
               WhittlesJr
               gador
             ];
diff --git a/pkgs/by-name/oc/octoprint/plugins.nix b/pkgs/by-name/oc/octoprint/plugins.nix
index e60016edfb73..3bb06d182cfc 100644
--- a/pkgs/by-name/oc/octoprint/plugins.nix
+++ b/pkgs/by-name/oc/octoprint/plugins.nix
@@ -122,7 +122,7 @@ in
       description = "Plugin for slicing via Cura Legacy from within OctoPrint";
       homepage = "https://github.com/OctoPrint/OctoPrint-CuraEngineLegacy";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ ];
+      maintainers = [ ];
     };
   };
 
@@ -408,7 +408,7 @@ in
       description = "Better print time estimation for OctoPrint";
       homepage = "https://github.com/eyal0/OctoPrint-PrintTimeGenius";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ ];
+      maintainers = [ ];
     };
   };
 
@@ -459,7 +459,7 @@ in
       description = "OctoPrint plugin to control ATX/AUX power supply";
       homepage = "https://github.com/kantlivelong/OctoPrint-PSUControl";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ ];
+      maintainers = [ ];
     };
   };
 
@@ -521,7 +521,7 @@ in
       description = "Simple stl viewer tab for OctoPrint";
       homepage = "https://github.com/jneilliii/Octoprint-STLViewer";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ abbradar ];
+      maintainers = [ ];
     };
   };
 
@@ -603,7 +603,7 @@ in
       description = "Show printers status in window title";
       homepage = "https://github.com/MoonshineSG/OctoPrint-TitleStatus";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ abbradar ];
+      maintainers = [ ];
     };
   };
 
@@ -623,7 +623,7 @@ in
       description = "Touch friendly interface for a small TFT module or phone for OctoPrint";
       homepage = "https://github.com/BillyBlaze/OctoPrint-TouchUI";
       license = licenses.agpl3Only;
-      maintainers = with maintainers; [ ];
+      maintainers = [ ];
     };
   };
 
diff --git a/pkgs/by-name/od/odroid-xu3-bootloader/package.nix b/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
index 33bcc22fd52d..a1e446db9eb8 100644
--- a/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
+++ b/pkgs/by-name/od/odroid-xu3-bootloader/package.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     platforms = platforms.linux;
     license = licenses.unfreeRedistributableFirmware;
     description = "Secure boot enabled boot loader for ODROID-XU{3,4}";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/op/opendkim/package.nix b/pkgs/by-name/op/opendkim/package.nix
index 37ab8aac3ed7..2b8a2190de05 100644
--- a/pkgs/by-name/op/opendkim/package.nix
+++ b/pkgs/by-name/op/opendkim/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "C library for producing DKIM-aware applications and an open source milter for providing DKIM service";
     homepage = "http://www.opendkim.org/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.bsd3;
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index aef6b92888fc..6e188f0cb8af 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -191,7 +191,7 @@ stdenv.mkDerivation {
     description = "Next-generation Java client toolkit";
     homepage = "https://openjdk.org/projects/openjfx/";
     license = lib.licenses.gpl2Classpath;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/op/openspades/package.nix b/pkgs/by-name/op/openspades/package.nix
index 5988ca9d4300..13e55f7d5a91 100644
--- a/pkgs/by-name/op/openspades/package.nix
+++ b/pkgs/by-name/op/openspades/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     platforms = platforms.all;
     maintainers = with maintainers; [
-      abbradar
       azahi
     ];
     # never built on aarch64-linux since first introduction in nixpkgs
diff --git a/pkgs/by-name/os/osi/package.nix b/pkgs/by-name/os/osi/package.nix
index 2c1a6f95def0..0bb2d186f3bd 100644
--- a/pkgs/by-name/os/osi/package.nix
+++ b/pkgs/by-name/os/osi/package.nix
@@ -62,6 +62,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/coin-or/Osi";
     license = licenses.epl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pa/pacparser/package.nix b/pkgs/by-name/pa/pacparser/package.nix
index 378a81b02dcf..e2a400e9e1ad 100644
--- a/pkgs/by-name/pa/pacparser/package.nix
+++ b/pkgs/by-name/pa/pacparser/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://pacparser.manugarg.com/";
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "pactester";
   };
 })
diff --git a/pkgs/by-name/pa/pam_pgsql/package.nix b/pkgs/by-name/pa/pam_pgsql/package.nix
index ef1edab6f03d..e21c64af05d1 100644
--- a/pkgs/by-name/pa/pam_pgsql/package.nix
+++ b/pkgs/by-name/pa/pam_pgsql/package.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/pam-pgsql/pam-pgsql";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pa/pamtester/package.nix b/pkgs/by-name/pa/pamtester/package.nix
index 294ef8fb5f3d..4bf254808f92 100644
--- a/pkgs/by-name/pa/pamtester/package.nix
+++ b/pkgs/by-name/pa/pamtester/package.nix
@@ -25,6 +25,6 @@ stdenv.mkDerivation rec {
     homepage = "https://pamtester.sourceforge.net/";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pa/paprefs/package.nix b/pkgs/by-name/pa/paprefs/package.nix
index 63ce64a74e2a..7308eb69a9e1 100644
--- a/pkgs/by-name/pa/paprefs/package.nix
+++ b/pkgs/by-name/pa/paprefs/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl2Plus;
 
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/pa/pavucontrol/package.nix b/pkgs/by-name/pa/pavucontrol/package.nix
index bb0c09158d8c..cc388685d8ee 100644
--- a/pkgs/by-name/pa/pavucontrol/package.nix
+++ b/pkgs/by-name/pa/pavucontrol/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       easily control the volume of all clients, sinks, etc.
     '';
     mainProgram = "pavucontrol";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/po/postsrsd/package.nix b/pkgs/by-name/po/postsrsd/package.nix
index 98d81aaa21e5..18bd8f159fdc 100644
--- a/pkgs/by-name/po/postsrsd/package.nix
+++ b/pkgs/by-name/po/postsrsd/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation rec {
     mainProgram = "postsrsd";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pr/primusLib/package.nix b/pkgs/by-name/pr/primusLib/package.nix
index dfe3c58ce1fa..77f37052f1bb 100644
--- a/pkgs/by-name/pr/primusLib/package.nix
+++ b/pkgs/by-name/pr/primusLib/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation {
       "x86_64-linux"
     ];
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pr/prosody-filer/package.nix b/pkgs/by-name/pr/prosody-filer/package.nix
index b92819c8f0dc..a4901bb7e7b3 100644
--- a/pkgs/by-name/pr/prosody-filer/package.nix
+++ b/pkgs/by-name/pr/prosody-filer/package.nix
@@ -21,7 +21,7 @@ buildGoModule {
 
   meta = with lib; {
     homepage = "https://github.com/ThomasLeister/prosody-filer";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.mit;
     platforms = platforms.linux;
     description = "Simple file server for handling XMPP http_upload requests";
diff --git a/pkgs/by-name/qp/qpdf/package.nix b/pkgs/by-name/qp/qpdf/package.nix
index 857ea50290a1..aab8a8f3e046 100644
--- a/pkgs/by-name/qp/qpdf/package.nix
+++ b/pkgs/by-name/qp/qpdf/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://qpdf.sourceforge.io/";
     description = "C++ library and set of programs that inspect and manipulate the structure of PDF files";
     license = lib.licenses.asl20; # as of 7.0.0, people may stay at artistic2
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "qpdf";
     platforms = lib.platforms.all;
     changelog = "https://github.com/qpdf/qpdf/blob/v${finalAttrs.version}/ChangeLog";
diff --git a/pkgs/by-name/rp/rpcbind/package.nix b/pkgs/by-name/rp/rpcbind/package.nix
index 71bd239aedf3..41cf39e44269 100644
--- a/pkgs/by-name/rp/rpcbind/package.nix
+++ b/pkgs/by-name/rp/rpcbind/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     license = licenses.bsd3;
     platforms = platforms.unix;
     homepage = "https://linux-nfs.org/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     longDescription = ''
       Universal addresses to RPC program number mapper.
     '';
diff --git a/pkgs/by-name/rp/rpcs3/package.nix b/pkgs/by-name/rp/rpcs3/package.nix
index 6f3a4a582b32..5d9b5b60ab1b 100644
--- a/pkgs/by-name/rp/rpcs3/package.nix
+++ b/pkgs/by-name/rp/rpcs3/package.nix
@@ -154,7 +154,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "PS3 emulator/debugger";
     homepage = "https://rpcs3.net/";
     maintainers = with maintainers; [
-      abbradar
       neonfuz
       ilian
     ];
diff --git a/pkgs/by-name/rp/rpmextract/package.nix b/pkgs/by-name/rp/rpmextract/package.nix
index 71630ed687c1..e728473e5df4 100644
--- a/pkgs/by-name/rp/rpmextract/package.nix
+++ b/pkgs/by-name/rp/rpmextract/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     description = "Script to extract RPM archives";
     platforms = platforms.all;
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "rpmextract";
   };
 }
diff --git a/pkgs/by-name/sc/schedtool/package.nix b/pkgs/by-name/sc/schedtool/package.nix
index 11c4e958f05f..284da9ffc211 100644
--- a/pkgs/by-name/sc/schedtool/package.nix
+++ b/pkgs/by-name/sc/schedtool/package.nix
@@ -32,6 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/freequaos/schedtool";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sc/scorched3d/package.nix b/pkgs/by-name/sc/scorched3d/package.nix
index cdfa6d7ca6b5..c0a08fd5ca43 100644
--- a/pkgs/by-name/sc/scorched3d/package.nix
+++ b/pkgs/by-name/sc/scorched3d/package.nix
@@ -72,6 +72,6 @@ stdenv.mkDerivation rec {
     description = "3D Clone of the classic Scorched Earth";
     license = licenses.gpl2Plus;
     platforms = platforms.linux; # maybe more
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sd/sdl-jstest/package.nix b/pkgs/by-name/sd/sdl-jstest/package.nix
index 2d2bd48387a3..5292d012d0df 100644
--- a/pkgs/by-name/sd/sdl-jstest/package.nix
+++ b/pkgs/by-name/sd/sdl-jstest/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation {
     description = "Simple SDL joystick test application for the console";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/soundfont-fluid/package.nix b/pkgs/by-name/so/soundfont-fluid/package.nix
index 606341847a0e..eb9b3941ccd2 100644
--- a/pkgs/by-name/so/soundfont-fluid/package.nix
+++ b/pkgs/by-name/so/soundfont-fluid/package.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation {
     homepage = "http://www.hammersound.net/";
     license = licenses.mit;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/st/stremio/package.nix b/pkgs/by-name/st/stremio/package.nix
index f71b9e098cec..55b5ce50284c 100644
--- a/pkgs/by-name/st/stremio/package.nix
+++ b/pkgs/by-name/st/stremio/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
       unfree
     ];
     maintainers = with lib.maintainers; [
-      abbradar
       griffi-gh
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sv/svox/package.nix b/pkgs/by-name/sv/svox/package.nix
index 7664f0433575..b859234e612a 100644
--- a/pkgs/by-name/sv/svox/package.nix
+++ b/pkgs/by-name/sv/svox/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
     homepage = "https://android.googlesource.com/platform/external/svox";
     platforms = platforms.linux;
     license = licenses.asl20;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "pico2wave";
   };
 }
diff --git a/pkgs/by-name/sw/swarm/package.nix b/pkgs/by-name/sw/swarm/package.nix
index a6113c0f54ef..b4432ace0953 100644
--- a/pkgs/by-name/sw/swarm/package.nix
+++ b/pkgs/by-name/sw/swarm/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation {
     homepage = "http://spinroot.com/";
     license = licenses.free;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/th/the-powder-toy/package.nix b/pkgs/by-name/th/the-powder-toy/package.nix
index 34bb72c9f55e..b34ba4b17444 100644
--- a/pkgs/by-name/th/the-powder-toy/package.nix
+++ b/pkgs/by-name/th/the-powder-toy/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      abbradar
       siraben
     ];
     mainProgram = "powder";
diff --git a/pkgs/by-name/th/thermald/package.nix b/pkgs/by-name/th/thermald/package.nix
index fbf1e7fdf9aa..77909a2c5c72 100644
--- a/pkgs/by-name/th/thermald/package.nix
+++ b/pkgs/by-name/th/thermald/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "i686-linux"
     ];
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "thermald";
   };
 }
diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index cb24d0e987b3..4250a98d0a3e 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -79,6 +79,6 @@ stdenv.mkDerivation {
     homepage = "https://unnethack.wordpress.com/";
     license = "nethack";
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ut/utsushi-networkscan/package.nix b/pkgs/by-name/ut/utsushi-networkscan/package.nix
index 7f339c15e404..377f32d50ff3 100644
--- a/pkgs/by-name/ut/utsushi-networkscan/package.nix
+++ b/pkgs/by-name/ut/utsushi-networkscan/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Network scan plugin for ImageScan v3";
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
     license = licenses.unfree;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/uw/uwsgi/package.nix b/pkgs/by-name/uw/uwsgi/package.nix
index 9426057e6b50..0f8fe4f8c98b 100644
--- a/pkgs/by-name/uw/uwsgi/package.nix
+++ b/pkgs/by-name/uw/uwsgi/package.nix
@@ -185,7 +185,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://uwsgi-docs.readthedocs.org/en/latest/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      abbradar
       schneefux
       globin
     ];
diff --git a/pkgs/by-name/vc/vcg/package.nix b/pkgs/by-name/vc/vcg/package.nix
index 8b4753d0f69d..487b4510263e 100644
--- a/pkgs/by-name/vc/vcg/package.nix
+++ b/pkgs/by-name/vc/vcg/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     description = "C++ library for manipulation, processing and displaying with OpenGL of triangle and tetrahedral meshes";
     license = licenses.gpl3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/wi/wipe/package.nix b/pkgs/by-name/wi/wipe/package.nix
index 117a32fec6bb..72ccce937c1d 100644
--- a/pkgs/by-name/wi/wipe/package.nix
+++ b/pkgs/by-name/wi/wipe/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     homepage = "https://wipe.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.abbradar ];
+    maintainers = [ ];
     mainProgram = "wipe";
   };
 }
diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index d853131809e2..dfd7e60cafa5 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -199,7 +199,6 @@ effectiveStdenv.mkDerivation rec {
     mainProgram = "xgboost";
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      abbradar
       nviets
     ];
   };
diff --git a/pkgs/by-name/xi/xiccd/package.nix b/pkgs/by-name/xi/xiccd/package.nix
index 9221077b3ac6..72751da6d3b9 100644
--- a/pkgs/by-name/xi/xiccd/package.nix
+++ b/pkgs/by-name/xi/xiccd/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "X color profile daemon";
     homepage = "https://github.com/agalakhov/xiccd";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "xiccd";
   };
diff --git a/pkgs/by-name/xi/xits-math/package.nix b/pkgs/by-name/xi/xits-math/package.nix
index d997fad5d11f..246635fe18f9 100644
--- a/pkgs/by-name/xi/xits-math/package.nix
+++ b/pkgs/by-name/xi/xits-math/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     description = "OpenType implementation of STIX fonts with math support";
     license = licenses.ofl;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/xl/xl2tpd/package.nix b/pkgs/by-name/xl/xl2tpd/package.nix
index f6b9abecb94b..aaf95affed29 100644
--- a/pkgs/by-name/xl/xl2tpd/package.nix
+++ b/pkgs/by-name/xl/xl2tpd/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     description = "Layer 2 Tunnelling Protocol Daemon (RFC 2661)";
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/xl/xlslib/package.nix b/pkgs/by-name/xl/xlslib/package.nix
index 175e91617bd3..e4f3ab83e567 100644
--- a/pkgs/by-name/xl/xlslib/package.nix
+++ b/pkgs/by-name/xl/xlslib/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/xlslib/";
     license = licenses.bsd2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ya/yaml-merge/package.nix b/pkgs/by-name/ya/yaml-merge/package.nix
index e83011bfe67f..6f4888729f59 100644
--- a/pkgs/by-name/ya/yaml-merge/package.nix
+++ b/pkgs/by-name/ya/yaml-merge/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/abbradar/yaml-merge";
     license = licenses.bsd2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ye/yed/package.nix b/pkgs/by-name/ye/yed/package.nix
index 0665320956b2..3fdce8e0b288 100644
--- a/pkgs/by-name/ye/yed/package.nix
+++ b/pkgs/by-name/ye/yed/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.yworks.com/products/yed";
     description = "Powerful desktop application that can be used to quickly and effectively generate high-quality diagrams";
     platforms = jre.meta.platforms;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "yed";
   };
 }
diff --git a/pkgs/by-name/ze/zeroc-ice/package.nix b/pkgs/by-name/ze/zeroc-ice/package.nix
index 2bcd6e85f399..a9639f7c52fa 100644
--- a/pkgs/by-name/ze/zeroc-ice/package.nix
+++ b/pkgs/by-name/ze/zeroc-ice/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     description = "Internet communications engine";
     license = licenses.gpl2Only;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/data/fonts/emojione/default.nix b/pkgs/data/fonts/emojione/default.nix
index d46325f6a81c..124561583440 100644
--- a/pkgs/data/fonts/emojione/default.nix
+++ b/pkgs/data/fonts/emojione/default.nix
@@ -61,6 +61,6 @@ stdenv.mkDerivation rec {
     description = "Open source emoji set";
     homepage = "http://emojione.com/";
     license = licenses.cc-by-40;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix b/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix
index 425a3b73a68a..1aab0a5605cd 100644
--- a/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix
+++ b/pkgs/desktops/xfce/applications/xfce4-volumed-pulse/default.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.xfce.org/apps/xfce4-volumed-pulse";
     mainProgram = "xfce4-volumed-pulse";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     teams = [ lib.teams.xfce ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/development/interpreters/spidermonkey/common.nix b/pkgs/development/interpreters/spidermonkey/common.nix
index be2a146097ad..d29b10978948 100644
--- a/pkgs/development/interpreters/spidermonkey/common.nix
+++ b/pkgs/development/interpreters/spidermonkey/common.nix
@@ -193,7 +193,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://spidermonkey.dev/";
     license = licenses.mpl20;
     maintainers = with maintainers; [
-      abbradar
       lostnet
       catap
     ];
diff --git a/pkgs/development/libraries/dee/default.nix b/pkgs/development/libraries/dee/default.nix
index a5dc5b7219af..ffd642bd847b 100644
--- a/pkgs/development/libraries/dee/default.nix
+++ b/pkgs/development/libraries/dee/default.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation rec {
     homepage = "https://launchpad.net/dee";
     license = licenses.lgpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
index e3eef5f1d22e..bba5e4f393db 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebkit.nix
@@ -109,7 +109,6 @@ qtModule {
 
   meta = {
     maintainers = with lib.maintainers; [
-      abbradar
       periklis
     ];
     knownVulnerabilities = [
diff --git a/pkgs/development/libraries/qtwebkit-plugins/default.nix b/pkgs/development/libraries/qtwebkit-plugins/default.nix
index 9d2541c0b721..88647d938293 100644
--- a/pkgs/development/libraries/qtwebkit-plugins/default.nix
+++ b/pkgs/development/libraries/qtwebkit-plugins/default.nix
@@ -37,6 +37,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/QupZilla/qtwebkit-plugins";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/libraries/vc/0.7.nix b/pkgs/development/libraries/vc/0.7.nix
index c894dc31de22..7636fbf2a0f5 100644
--- a/pkgs/development/libraries/vc/0.7.nix
+++ b/pkgs/development/libraries/vc/0.7.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/VcDevel/Vc";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken =
       (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)
diff --git a/pkgs/development/libraries/vc/default.nix b/pkgs/development/libraries/vc/default.nix
index 8ff1ccd81d53..4bf520a6c55c 100644
--- a/pkgs/development/libraries/vc/default.nix
+++ b/pkgs/development/libraries/vc/default.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/VcDevel/Vc";
     license = licenses.bsd3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/awesome-slugify/default.nix b/pkgs/development/python-modules/awesome-slugify/default.nix
index 1b43d389ee75..f0ff466b9fce 100644
--- a/pkgs/development/python-modules/awesome-slugify/default.nix
+++ b/pkgs/development/python-modules/awesome-slugify/default.nix
@@ -38,6 +38,6 @@ buildPythonPackage rec {
     description = "Python flexible slugify function";
     license = licenses.gpl3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/chainmap/default.nix b/pkgs/development/python-modules/chainmap/default.nix
index 3babd3d41897..ec3bdce9c713 100644
--- a/pkgs/development/python-modules/chainmap/default.nix
+++ b/pkgs/development/python-modules/chainmap/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     description = "Backport/clone of ChainMap";
     homepage = "https://bitbucket.org/jeunice/chainmap";
     license = licenses.psfl;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/crc16/default.nix b/pkgs/development/python-modules/crc16/default.nix
index 6ef211c06fba..2fb033d80b00 100644
--- a/pkgs/development/python-modules/crc16/default.nix
+++ b/pkgs/development/python-modules/crc16/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     description = "Python library for calculating CRC16";
     homepage = "https://code.google.com/archive/p/pycrc16/";
     license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/datatable/default.nix b/pkgs/development/python-modules/datatable/default.nix
index 374caec8582a..95366472ac9c 100644
--- a/pkgs/development/python-modules/datatable/default.nix
+++ b/pkgs/development/python-modules/datatable/default.nix
@@ -70,6 +70,6 @@ buildPythonPackage rec {
     description = "data.table for Python";
     homepage = "https://github.com/h2oai/datatable";
     license = licenses.mpl20;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-assets/default.nix b/pkgs/development/python-modules/flask-assets/default.nix
index b51762a23926..d529ad159f4a 100644
--- a/pkgs/development/python-modules/flask-assets/default.nix
+++ b/pkgs/development/python-modules/flask-assets/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/miracle2k/flask-assets";
     description = "Asset management for Flask, to compress and merge CSS and Javascript files";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-login/default.nix b/pkgs/development/python-modules/flask-login/default.nix
index ce9da8b158dc..291c89da6b01 100644
--- a/pkgs/development/python-modules/flask-login/default.nix
+++ b/pkgs/development/python-modules/flask-login/default.nix
@@ -53,6 +53,6 @@ buildPythonPackage rec {
     description = "User session management for Flask";
     homepage = "https://github.com/maxcountryman/flask-login";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-principal/default.nix b/pkgs/development/python-modules/flask-principal/default.nix
index f85610d84f9e..b86c6a52b6c6 100644
--- a/pkgs/development/python-modules/flask-principal/default.nix
+++ b/pkgs/development/python-modules/flask-principal/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "http://packages.python.org/Flask-Principal/";
     description = "Identity management for flask";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-script/default.nix b/pkgs/development/python-modules/flask-script/default.nix
index 3a7a8693385e..781a5398670c 100644
--- a/pkgs/development/python-modules/flask-script/default.nix
+++ b/pkgs/development/python-modules/flask-script/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/smurfix/flask-script";
     description = "Scripting support for Flask";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/hmmlearn/default.nix b/pkgs/development/python-modules/hmmlearn/default.nix
index deaaa0362269..b12d9b415349 100644
--- a/pkgs/development/python-modules/hmmlearn/default.nix
+++ b/pkgs/development/python-modules/hmmlearn/default.nix
@@ -47,6 +47,6 @@ buildPythonPackage rec {
     description = "Hidden Markov Models in Python with scikit-learn like API";
     homepage = "https://github.com/hmmlearn/hmmlearn";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/libarcus/default.nix b/pkgs/development/python-modules/libarcus/default.nix
index cf13ca12e3e2..b408fdbb5f48 100644
--- a/pkgs/development/python-modules/libarcus/default.nix
+++ b/pkgs/development/python-modules/libarcus/default.nix
@@ -44,8 +44,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Ultimaker/libArcus";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
index da39e67f5225..a2522c5dc816 100644
--- a/pkgs/development/python-modules/libsavitar/default.nix
+++ b/pkgs/development/python-modules/libsavitar/default.nix
@@ -36,7 +36,6 @@ buildPythonPackage rec {
     license = licenses.lgpl3Plus;
     platforms = platforms.unix;
     maintainers = with maintainers; [
-      abbradar
       orivej
     ];
   };
diff --git a/pkgs/development/python-modules/mlrose/default.nix b/pkgs/development/python-modules/mlrose/default.nix
index 8e303b4de62f..c10866a6408c 100644
--- a/pkgs/development/python-modules/mlrose/default.nix
+++ b/pkgs/development/python-modules/mlrose/default.nix
@@ -51,6 +51,6 @@ buildPythonPackage rec {
     description = "Machine Learning, Randomized Optimization and SEarch";
     homepage = "https://github.com/gkhayes/mlrose";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index 8d522d0c24e5..be51deb7592f 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -60,6 +60,6 @@ buildPythonPackage rec {
     homepage = "https://dev.gajim.org/gajim/python-nbxmpp";
     description = "Non-blocking Jabber/XMPP module";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/plyfile/default.nix b/pkgs/development/python-modules/plyfile/default.nix
index babf414c11a4..5c1241343d5e 100644
--- a/pkgs/development/python-modules/plyfile/default.nix
+++ b/pkgs/development/python-modules/plyfile/default.nix
@@ -36,6 +36,6 @@ buildPythonPackage rec {
   meta = {
     description = "NumPy-based text/binary PLY file reader/writer for Python";
     homepage = "https://github.com/dranjan/python-plyfile";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pychromecast/default.nix b/pkgs/development/python-modules/pychromecast/default.nix
index 0a5f43eeb186..56c3b6184b93 100644
--- a/pkgs/development/python-modules/pychromecast/default.nix
+++ b/pkgs/development/python-modules/pychromecast/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/home-assistant-libs/pychromecast";
     changelog = "https://github.com/home-assistant-libs/pychromecast/releases/tag/${src.tag}";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/pylru/default.nix b/pkgs/development/python-modules/pylru/default.nix
index 4cc3c20817ab..9e2cdd162842 100644
--- a/pkgs/development/python-modules/pylru/default.nix
+++ b/pkgs/development/python-modules/pylru/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Least recently used (LRU) cache implementation";
     homepage = "https://github.com/jlhutch/pylru";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pymystem3/default.nix b/pkgs/development/python-modules/pymystem3/default.nix
index 0dd0b329acd0..9cf9eb106c2d 100644
--- a/pkgs/development/python-modules/pymystem3/default.nix
+++ b/pkgs/development/python-modules/pymystem3/default.nix
@@ -36,6 +36,6 @@ buildPythonPackage rec {
     description = "Python wrapper for the Yandex MyStem 3.1 morpholocial analyzer of the Russian language";
     homepage = "https://github.com/nlpub/pymystem3";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pyspf/default.nix b/pkgs/development/python-modules/pyspf/default.nix
index bde01221be42..73295e3793c7 100644
--- a/pkgs/development/python-modules/pyspf/default.nix
+++ b/pkgs/development/python-modules/pyspf/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "http://bmsi.com/python/milter.html";
     description = "Python API for Sendmail Milters (SPF)";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.gpl2;
   };
 }
diff --git a/pkgs/development/python-modules/python-axolotl-curve25519/default.nix b/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
index 6dfdab632d04..dcdb14545349 100644
--- a/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
+++ b/pkgs/development/python-modules/python-axolotl-curve25519/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage rec {
   meta = {
     homepage = "https://github.com/tgalal/python-axolotl-curve25519";
     description = "Curve25519 with ed25519 signatures";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     license = lib.licenses.gpl3;
   };
 }
diff --git a/pkgs/development/python-modules/python-axolotl/default.nix b/pkgs/development/python-modules/python-axolotl/default.nix
index 8af55b83ff58..48f9794db058 100644
--- a/pkgs/development/python-modules/python-axolotl/default.nix
+++ b/pkgs/development/python-modules/python-axolotl/default.nix
@@ -26,7 +26,7 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = "https://github.com/tgalal/python-axolotl";
     description = "Python port of libaxolotl-android";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.gpl3;
   };
 }
diff --git a/pkgs/development/python-modules/python-pam/default.nix b/pkgs/development/python-modules/python-pam/default.nix
index 3df5479a72c0..05135fdae841 100644
--- a/pkgs/development/python-modules/python-pam/default.nix
+++ b/pkgs/development/python-modules/python-pam/default.nix
@@ -42,7 +42,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/FirefighterBlu3/python-pam";
     license = licenses.mit;
     maintainers = with maintainers; [
-      abbradar
       mkg20001
     ];
   };
diff --git a/pkgs/development/python-modules/python-uinput/default.nix b/pkgs/development/python-modules/python-uinput/default.nix
index 01f1f2483282..a40267a5f6a5 100644
--- a/pkgs/development/python-modules/python-uinput/default.nix
+++ b/pkgs/development/python-modules/python-uinput/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Pythonic API to Linux uinput kernel module";
     homepage = "https://tjjr.fi/sw/python-uinput/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index 8c9810bdd5fa..4543c90e1e42 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "Alternative regular expression module, to replace re";
     homepage = "https://bitbucket.org/mrabarnett/mrab-regex";
     license = licenses.psfl;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sarge/default.nix b/pkgs/development/python-modules/sarge/default.nix
index 34eed3242f03..3c86f1448599 100644
--- a/pkgs/development/python-modules/sarge/default.nix
+++ b/pkgs/development/python-modules/sarge/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     description = "Python wrapper for subprocess which provides command pipeline functionality";
     homepage = "https://sarge.readthedocs.org/";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sockjs-tornado/default.nix b/pkgs/development/python-modules/sockjs-tornado/default.nix
index dd653621d6c5..ba23c3e7493d 100644
--- a/pkgs/development/python-modules/sockjs-tornado/default.nix
+++ b/pkgs/development/python-modules/sockjs-tornado/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/mrjoes/sockjs-tornado/";
     description = "SockJS python server implementation on top of Tornado framework";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sphfile/default.nix b/pkgs/development/python-modules/sphfile/default.nix
index 806f39efa63b..b659f9a4403d 100644
--- a/pkgs/development/python-modules/sphfile/default.nix
+++ b/pkgs/development/python-modules/sphfile/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     description = "Numpy-based NIST SPH audio-file reader";
     homepage = "https://github.com/mcfletch/sphfile";
     license = licenses.mit;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/tensorboard-data-server/default.nix b/pkgs/development/python-modules/tensorboard-data-server/default.nix
index ef0662c4c2da..37fbd1eb700a 100644
--- a/pkgs/development/python-modules/tensorboard-data-server/default.nix
+++ b/pkgs/development/python-modules/tensorboard-data-server/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Fast data loading for TensorBoard";
     homepage = "https://github.com/tensorflow/tensorboard/tree/master/tensorboard/data/server";
     license = licenses.asl20;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tensorboard/default.nix b/pkgs/development/python-modules/tensorboard/default.nix
index 2a7be3be31b1..ac4647c99f13 100644
--- a/pkgs/development/python-modules/tensorboard/default.nix
+++ b/pkgs/development/python-modules/tensorboard/default.nix
@@ -77,6 +77,6 @@ buildPythonPackage rec {
     homepage = "https://www.tensorflow.org/";
     license = lib.licenses.asl20;
     mainProgram = "tensorboard";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/tensorflow/bin.nix b/pkgs/development/python-modules/tensorflow/bin.nix
index a3d566987e0b..ddbdedd266e1 100644
--- a/pkgs/development/python-modules/tensorflow/bin.nix
+++ b/pkgs/development/python-modules/tensorflow/bin.nix
@@ -226,9 +226,7 @@ buildPythonPackage rec {
     homepage = "http://tensorflow.org";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
     badPlatforms = [ "x86_64-darwin" ];
     # unsupported combination
     broken = stdenv.hostPlatform.isDarwin && cudaSupport;
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 8d334c5cc8b7..d4b4fee8e7bb 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -581,7 +581,7 @@ let
       description = "Computation using data flow graphs for scalable machine learning";
       homepage = "http://tensorflow.org";
       license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ abbradar ];
+      maintainers = [ ];
       platforms = with lib.platforms; linux ++ darwin;
       broken =
         stdenv.hostPlatform.isDarwin
diff --git a/pkgs/development/python-modules/typesentry/default.nix b/pkgs/development/python-modules/typesentry/default.nix
index adb56fd0ad82..9697c85beae0 100644
--- a/pkgs/development/python-modules/typesentry/default.nix
+++ b/pkgs/development/python-modules/typesentry/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage {
     description = "Python 2.7 & 3.5+ runtime type-checker";
     homepage = "https://github.com/h2oai/typesentry";
     license = licenses.asl20;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/uranium/default.nix b/pkgs/development/python-modules/uranium/default.nix
index cb3bde14e581..88adb319bc29 100644
--- a/pkgs/development/python-modules/uranium/default.nix
+++ b/pkgs/development/python-modules/uranium/default.nix
@@ -59,8 +59,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Ultimaker/Uranium";
     license = licenses.lgpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      abbradar
-    ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/virtkey/default.nix b/pkgs/development/python-modules/virtkey/default.nix
index 553721e83eea..89d15ad66c30 100644
--- a/pkgs/development/python-modules/virtkey/default.nix
+++ b/pkgs/development/python-modules/virtkey/default.nix
@@ -42,6 +42,6 @@ buildPythonPackage rec {
     description = "Extension to emulate keypresses and to get the layout information from the X server";
     homepage = "https://launchpad.net/virtkey";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/webassets/default.nix b/pkgs/development/python-modules/webassets/default.nix
index d64ca27ece01..347eadfdcfb6 100644
--- a/pkgs/development/python-modules/webassets/default.nix
+++ b/pkgs/development/python-modules/webassets/default.nix
@@ -68,6 +68,6 @@ buildPythonPackage rec {
     mainProgram = "webassets";
     homepage = "https://github.com/miracle2k/webassets/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/zeroc-ice/default.nix b/pkgs/development/python-modules/zeroc-ice/default.nix
index 9217dddaa6cf..bab5db2297c5 100644
--- a/pkgs/development/python-modules/zeroc-ice/default.nix
+++ b/pkgs/development/python-modules/zeroc-ice/default.nix
@@ -32,6 +32,6 @@ buildPythonPackage rec {
     license = licenses.gpl2;
     description = "Comprehensive RPC framework with support for Python, C++, .NET, Java, JavaScript and more";
     mainProgram = "slice2py";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/zeroconf/default.nix b/pkgs/development/python-modules/zeroconf/default.nix
index 27e920f19833..8c72f6d2cca9 100644
--- a/pkgs/development/python-modules/zeroconf/default.nix
+++ b/pkgs/development/python-modules/zeroconf/default.nix
@@ -66,6 +66,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/python-zeroconf/python-zeroconf";
     changelog = "https://github.com/python-zeroconf/python-zeroconf/blob/${src.tag}/CHANGELOG.md";
     license = licenses.lgpl21Only;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python2-modules/scandir/default.nix b/pkgs/development/python2-modules/scandir/default.nix
index c11a76eb1cda..48adbc976009 100644
--- a/pkgs/development/python2-modules/scandir/default.nix
+++ b/pkgs/development/python2-modules/scandir/default.nix
@@ -25,6 +25,6 @@ buildPythonPackage rec {
     description = "Better directory iterator and faster os.walk()";
     homepage = "https://github.com/benhoyt/scandir";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/crawl/default.nix b/pkgs/games/crawl/default.nix
index 8a21ea4bed56..09f7600b0244 100644
--- a/pkgs/games/crawl/default.nix
+++ b/pkgs/games/crawl/default.nix
@@ -132,6 +132,6 @@ stdenv.mkDerivation rec {
       licenses.zlib
       cc0
     ];
-    maintainers = [ maintainers.abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/doom-ports/slade/default.nix b/pkgs/games/doom-ports/slade/default.nix
index 99418f2499ea..e804417ee625 100644
--- a/pkgs/games/doom-ports/slade/default.nix
+++ b/pkgs/games/doom-ports/slade/default.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation rec {
     homepage = "http://slade.mancubus.net/";
     license = lib.licenses.gpl2Only; # https://github.com/sirjuddington/SLADE/issues/1754
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/dwarf-fortress/dfhack/default.nix b/pkgs/games/dwarf-fortress/dfhack/default.nix
index 82f20430d1fa..a97439344ab0 100644
--- a/pkgs/games/dwarf-fortress/dfhack/default.nix
+++ b/pkgs/games/dwarf-fortress/dfhack/default.nix
@@ -243,7 +243,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       robbinch
       a1russell
-      abbradar
       numinit
       ncfavier
     ];
diff --git a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
index ce41cd2c3398..75be441dd985 100644
--- a/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
+++ b/pkgs/games/dwarf-fortress/dwarf-therapist/default.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
     mainProgram = "dwarftherapist";
     description = "Tool to manage dwarves in a running game of Dwarf Fortress";
     maintainers = with maintainers; [
-      abbradar
       bendlas
       numinit
     ];
diff --git a/pkgs/games/dwarf-fortress/game.nix b/pkgs/games/dwarf-fortress/game.nix
index b9e1000bb2b1..1fd93ff69036 100644
--- a/pkgs/games/dwarf-fortress/game.nix
+++ b/pkgs/games/dwarf-fortress/game.nix
@@ -194,7 +194,6 @@ stdenv.mkDerivation {
       a1russell
       robbinch
       roconnor
-      abbradar
       numinit
       shazow
       ncfavier
diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
index 15bb084c1e00..4d47e4102575 100644
--- a/pkgs/games/dwarf-fortress/unfuck.nix
+++ b/pkgs/games/dwarf-fortress/unfuck.nix
@@ -124,7 +124,6 @@ stdenv.mkDerivation {
     license = licenses.free;
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      abbradar
       numinit
     ];
   };
diff --git a/pkgs/games/nethack/default.nix b/pkgs/games/nethack/default.nix
index da9a3ee83a00..2f157d4887ab 100644
--- a/pkgs/games/nethack/default.nix
+++ b/pkgs/games/nethack/default.nix
@@ -227,7 +227,7 @@ stdenv.mkDerivation rec {
     homepage = "http://nethack.org/";
     license = "nethack";
     platforms = if x11Mode then platforms.linux else platforms.unix;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "nethack";
   };
 }
diff --git a/pkgs/games/openmw/default.nix b/pkgs/games/openmw/default.nix
index 8201d10e847d..3315e64f52c2 100644
--- a/pkgs/games/openmw/default.nix
+++ b/pkgs/games/openmw/default.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation rec {
     homepage = "https://openmw.org";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
-      abbradar
       marius851000
     ];
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/games/quake3/content/arena.nix b/pkgs/games/quake3/content/arena.nix
index 3d5b85717282..cb215cd263af 100644
--- a/pkgs/games/quake3/content/arena.nix
+++ b/pkgs/games/quake3/content/arena.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.idsoftware.com/";
     license = lib.licenses.unfreeRedistributable;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/games/quake3/content/demo.nix b/pkgs/games/quake3/content/demo.nix
index 9be05d8b90bb..3edf3e76a6b1 100644
--- a/pkgs/games/quake3/content/demo.nix
+++ b/pkgs/games/quake3/content/demo.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation {
     homepage = "https://www.idsoftware.com/";
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/quake3/content/pointrelease.nix b/pkgs/games/quake3/content/pointrelease.nix
index e3b548596070..6eb81e2bc7ce 100644
--- a/pkgs/games/quake3/content/pointrelease.nix
+++ b/pkgs/games/quake3/content/pointrelease.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation {
     description = "Quake 3 Arena point release";
     license = licenses.unfreeRedistributable;
     platforms = platforms.all;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/games/warsow/default.nix b/pkgs/games/warsow/default.nix
index d586265e581e..b7f96d0272ca 100644
--- a/pkgs/games/warsow/default.nix
+++ b/pkgs/games/warsow/default.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     homepage = "http://www.warsow.net";
     license = licenses.unfreeRedistributable;
     maintainers = with maintainers; [
-      abbradar
     ];
     platforms = warsow-engine.meta.platforms;
   };
diff --git a/pkgs/games/warsow/engine.nix b/pkgs/games/warsow/engine.nix
index 4fa5dfad7e5b..8a7113aae559 100644
--- a/pkgs/games/warsow/engine.nix
+++ b/pkgs/games/warsow/engine.nix
@@ -87,7 +87,6 @@ stdenv.mkDerivation {
     homepage = "http://www.warsow.net";
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
-      abbradar
     ];
     platforms = platforms.linux;
     broken = stdenv.hostPlatform.isAarch64;
diff --git a/pkgs/games/wesnoth/default.nix b/pkgs/games/wesnoth/default.nix
index a38830086375..1db4ae430e28 100644
--- a/pkgs/games/wesnoth/default.nix
+++ b/pkgs/games/wesnoth/default.nix
@@ -117,7 +117,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/wesnoth/wesnoth/blob/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      abbradar
       niklaskorz
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/os-specific/linux/bbswitch/default.nix b/pkgs/os-specific/linux/bbswitch/default.nix
index eab7eb5a1d93..b42cc6660569 100644
--- a/pkgs/os-specific/linux/bbswitch/default.nix
+++ b/pkgs/os-specific/linux/bbswitch/default.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation {
       "i686-linux"
     ];
     homepage = "https://github.com/Bumblebee-Project/bbswitch";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.gpl2Plus;
   };
 }
diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index d95688c9766c..39389a93da74 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     hydraPlatforms = [ ];
     license = licenses.unfree;
     mainProgram = "DisplayLinkManager";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = [
       "x86_64-linux"
       "i686-linux"
diff --git a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
index 749dc2acfb27..d125cf520447 100644
--- a/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/persistenced.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     description = "Settings application for NVIDIA graphics cards";
     license = licenses.unfreeRedistributable;
     platforms = nvidia_x11.meta.platforms;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "nvidia-persistenced";
   };
 }
diff --git a/pkgs/os-specific/linux/nvidia-x11/settings.nix b/pkgs/os-specific/linux/nvidia-x11/settings.nix
index 15f3dad44275..5ab9b0066a58 100644
--- a/pkgs/os-specific/linux/nvidia-x11/settings.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/settings.nix
@@ -37,7 +37,6 @@ let
     homepage = "https://www.nvidia.com/object/unix.html";
     platforms = nvidia_x11.meta.platforms;
     maintainers = with maintainers; [
-      abbradar
       aidalgol
     ];
   };
diff --git a/pkgs/servers/mail/spf-engine/default.nix b/pkgs/servers/mail/spf-engine/default.nix
index bb7f9f0b7a38..a6b21036c141 100644
--- a/pkgs/servers/mail/spf-engine/default.nix
+++ b/pkgs/servers/mail/spf-engine/default.nix
@@ -37,7 +37,7 @@ buildPythonApplication rec {
   meta = {
     homepage = "https://launchpad.net/spf-engine/";
     description = "Postfix policy engine for Sender Policy Framework (SPF) checking";
-    maintainers = with lib.maintainers; [ abbradar ];
+    maintainers = [ ];
     license = lib.licenses.asl20;
   };
 }
diff --git a/pkgs/servers/mtprotoproxy/default.nix b/pkgs/servers/mtprotoproxy/default.nix
index 4c0ed8d0abda..773f41d6de70 100644
--- a/pkgs/servers/mtprotoproxy/default.nix
+++ b/pkgs/servers/mtprotoproxy/default.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     homepage = "https://github.com/alexbers/mtprotoproxy";
     platforms = python.meta.platforms;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "mtprotoproxy";
   };
 }
diff --git a/pkgs/servers/nosql/influxdb2/cli.nix b/pkgs/servers/nosql/influxdb2/cli.nix
index 85b3e910b696..f22bca89052e 100644
--- a/pkgs/servers/nosql/influxdb2/cli.nix
+++ b/pkgs/servers/nosql/influxdb2/cli.nix
@@ -42,7 +42,7 @@ buildGoModule {
     description = "CLI for managing resources in InfluxDB v2";
     license = licenses.mit;
     homepage = "https://influxdata.com/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "influx";
   };
 }
diff --git a/pkgs/servers/nosql/influxdb2/default.nix b/pkgs/servers/nosql/influxdb2/default.nix
index 6628e1130ce2..bacf1c7feb55 100644
--- a/pkgs/servers/nosql/influxdb2/default.nix
+++ b/pkgs/servers/nosql/influxdb2/default.nix
@@ -136,6 +136,6 @@ buildGoModule {
     description = "Open-source distributed time series database";
     license = licenses.mit;
     homepage = "https://influxdata.com/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
index 744fbfc50a81..ea9025a0dd78 100644
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ b/pkgs/tools/X11/virtualgl/lib.nix
@@ -67,6 +67,6 @@ stdenv.mkDerivation rec {
     description = "X11 GL rendering in a remote computer with full 3D hw acceleration";
     license = licenses.wxWindows;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/tools/misc/grub4dos/default.nix b/pkgs/tools/misc/grub4dos/default.nix
index af5cc1d8b0e2..25651c6f5c58 100644
--- a/pkgs/tools/misc/grub4dos/default.nix
+++ b/pkgs/tools/misc/grub4dos/default.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "http://grub4dos.chenall.net/";
     description = "GRUB for DOS is the dos extension of GRUB";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
     # Needs a port to modern binutils:
diff --git a/pkgs/tools/misc/scfbuild/default.nix b/pkgs/tools/misc/scfbuild/default.nix
index 6dfe9d0a0a63..e5831a33ce9a 100644
--- a/pkgs/tools/misc/scfbuild/default.nix
+++ b/pkgs/tools/misc/scfbuild/default.nix
@@ -43,7 +43,7 @@ buildPythonApplication {
     description = "SVGinOT color font builder";
     homepage = "https://github.com/13rac1/scfbuild";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     mainProgram = "scfbuild";
   };
 }
diff --git a/pkgs/tools/misc/tlp/default.nix b/pkgs/tools/misc/tlp/default.nix
index 99ea5484c214..04564c690f1a 100644
--- a/pkgs/tools/misc/tlp/default.nix
+++ b/pkgs/tools/misc/tlp/default.nix
@@ -143,7 +143,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     mainProgram = "tlp";
     maintainers = with maintainers; [
-      abbradar
       lovesegfault
     ];
     license = licenses.gpl2Plus;
diff --git a/pkgs/tools/networking/openvpn/update-resolv-conf.nix b/pkgs/tools/networking/openvpn/update-resolv-conf.nix
index 4d8adb867e47..3ae303a1d53a 100644
--- a/pkgs/tools/networking/openvpn/update-resolv-conf.nix
+++ b/pkgs/tools/networking/openvpn/update-resolv-conf.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     description = "Script to update your /etc/resolv.conf with DNS settings that come from the received push dhcp-options";
     homepage = "https://github.com/masterkorp/openvpn-update-resolv-conf/";
-    maintainers = with maintainers; [ abbradar ];
+    maintainers = [ ];
     license = licenses.gpl2Only;
     platforms = platforms.unix;
   };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 8ae45e88e52e..5ff4d114a76c 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -4712,7 +4712,6 @@ with self;
       homepage = "https://pcsc-perl.apdu.fr/";
       license = with lib.licenses; [ gpl2Plus ];
       maintainers = with maintainers; [
-        abbradar
         anthonyroussel
       ];
     };
@@ -8192,7 +8191,7 @@ with self;
         artistic1
         gpl1Plus
       ];
-      maintainers = with maintainers; [ ];
+      maintainers = [ ];
       mainProgram = "hexdump";
     };
   };
