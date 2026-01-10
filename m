From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] treewide: rename all references to xorg.libXtst to libxtst
Date: Sat, 10 Jan 2026 21:52:40 +0000
Message-ID: <478832.patch.fb27d8aafa0c@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/fb27d8aafa0cf0db06c92934ca82d79af53afdbf
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix    | 3 ++-
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix    | 3 ++-
 .../editors/android-studio-for-platform/common.nix          | 4 ++--
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/editors/eclipse/build-eclipse.nix         | 6 +++---
 pkgs/applications/editors/eclipse/default.nix               | 4 ++--
 pkgs/applications/editors/sublime/4/common.nix              | 4 ++--
 pkgs/applications/graphics/rawtherapee/default.nix          | 4 ++--
 pkgs/applications/misc/copyq/default.nix                    | 4 ++--
 .../misc/cubocore-packages/corekeyboard/default.nix         | 4 ++--
 pkgs/applications/misc/goldendict-ng/default.nix            | 4 ++--
 pkgs/applications/misc/goldendict/default.nix               | 4 ++--
 pkgs/applications/misc/input-leap/default.nix               | 4 ++--
 pkgs/applications/misc/maliit-framework/default.nix         | 4 ++--
 pkgs/applications/misc/opencpn/default.nix                  | 4 ++--
 pkgs/applications/misc/qMasterPassword/default.nix          | 4 ++--
 pkgs/applications/misc/rescuetime/default.nix               | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix   | 6 +++---
 .../networking/browsers/firefox-bin/default.nix             | 4 ++--
 .../networking/instant-messengers/discord/linux.nix         | 6 +++---
 .../networking/instant-messengers/franz/generic.nix         | 4 ++--
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 4 ++--
 .../networking/remote/citrix-workspace/generic.nix          | 6 +++---
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/office/libreoffice/default.nix            | 4 ++--
 pkgs/applications/science/math/cplex/default.nix            | 6 +++---
 pkgs/applications/science/math/wolfram-engine/default.nix   | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix          | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 .../applications/video/obs-studio/plugins/input-overlay.nix | 3 ++-
 pkgs/applications/video/streamlink-twitch-gui/bin.nix       | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix           | 3 ++-
 pkgs/by-name/_1/_1fps/package.nix                           | 4 ++--
 pkgs/by-name/ai/airwin2rack/package.nix                     | 4 ++--
 pkgs/by-name/an/ansel/package.nix                           | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/ap/appgate-sdp/package.nix                     | 4 ++--
 pkgs/by-name/ar/art/package.nix                             | 4 ++--
 pkgs/by-name/at/at-spi2-core/package.nix                    | 4 ++--
 pkgs/by-name/au/audacity/package.nix                        | 4 ++--
 pkgs/by-name/av/avocode/package.nix                         | 4 ++--
 pkgs/by-name/bi/bitwig-studio3/package.nix                  | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                      | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/bu/bucklespring-libinput/package.nix           | 4 ++--
 pkgs/by-name/ca/caribou/package.nix                         | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                     | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                 | 4 ++--
 pkgs/by-name/ci/cinnamon-session/package.nix                | 4 ++--
 pkgs/by-name/ci/cinnamon/package.nix                        | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/co/codeql/package.nix                          | 4 ++--
 pkgs/by-name/co/conduktor/package.nix                       | 4 ++--
 pkgs/by-name/co/cov-build/package.nix                       | 4 ++--
 pkgs/by-name/cp/cpu-x/package.nix                           | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                         | 4 ++--
 pkgs/by-name/da/daktilo/package.nix                         | 4 ++--
 pkgs/by-name/da/darktable/package.nix                       | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/da/davmail/package.nix                         | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                        | 4 ++--
 pkgs/by-name/di/diodon/package.nix                          | 4 ++--
 pkgs/by-name/e-/e-search/package.nix                        | 3 ++-
 pkgs/by-name/ec/eclipse-mat/package.nix                     | 6 +++---
 pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix     | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix                 | 2 +-
 pkgs/by-name/en/entangle/package.nix                        | 4 ++--
 pkgs/by-name/es/espanso/package.nix                         | 4 ++--
 pkgs/by-name/eu/eudic/package.nix                           | 4 ++--
 pkgs/by-name/ex/exodus/package.nix                          | 4 ++--
 pkgs/by-name/fa/fastmail-desktop/linux.nix                  | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                          | 6 +++---
 pkgs/by-name/fl/floorp-bin-unwrapped/package.nix            | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/ga/gamehub/package.nix                         | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                       | 3 ++-
 pkgs/by-name/ge/geis/package.nix                            | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/gr/grail/package.nix                           | 4 ++--
 pkgs/by-name/ha/hakuneko/package.nix                        | 4 ++--
 pkgs/by-name/ha/hardinfo2/package.nix                       | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix                        | 4 ++--
 pkgs/by-name/hi/hime/package.nix                            | 4 ++--
 pkgs/by-name/hm/hmcl/package.nix                            | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/id/ideogram/package.nix                        | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/ip/ipmiview/package.nix                        | 4 ++--
 pkgs/by-name/ip/ipscan/package.nix                          | 4 ++--
 pkgs/by-name/it/itgmania/package.nix                        | 4 ++--
 pkgs/by-name/ja/jameica/package.nix                         | 4 ++--
 pkgs/by-name/ji/jitsi-meet-electron/package.nix             | 4 ++--
 pkgs/by-name/ju/juce/package.nix                            | 4 ++--
 pkgs/by-name/ka/kando/package.nix                           | 4 ++--
 pkgs/by-name/ke/keepassxc/package.nix                       | 4 ++--
 pkgs/by-name/ke/keeweb/package.nix                          | 4 ++--
 pkgs/by-name/ke/keym/package.nix                            | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                          | 4 ++--
 pkgs/by-name/ke/keyspersecond/package.nix                   | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                              | 4 ++--
 pkgs/by-name/kn/knobkraft-orm/package.nix                   | 4 ++--
 pkgs/by-name/ks/ksuperkey/package.nix                       | 4 ++--
 pkgs/by-name/la/lan-mouse/package.nix                       | 4 ++--
 pkgs/by-name/li/libfakekey/package.nix                      | 4 ++--
 pkgs/by-name/li/librewolf-bin-unwrapped/package.nix         | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                      | 3 ++-
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/ma/magpie/package.nix                          | 4 ++--
 pkgs/by-name/ma/mailspring/linux.nix                        | 4 ++--
 pkgs/by-name/ma/marvin/package.nix                          | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 4 ++--
 pkgs/by-name/mc/mcpelauncher-client/package.nix             | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mi/microsoft-identity-broker/package.nix       | 4 ++--
 pkgs/by-name/mi/mid2key/package.nix                         | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                 | 4 ++--
 pkgs/by-name/mo/mouse-actions-gui/package.nix               | 4 ++--
 pkgs/by-name/mo/mouse-actions/package.nix                   | 4 ++--
 pkgs/by-name/mo/mousetweaks/package.nix                     | 4 ++--
 pkgs/by-name/mu/muffin/package.nix                          | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix                 | 6 +++---
 pkgs/by-name/mu/mullvad-vpn/package.nix                     | 4 ++--
 pkgs/by-name/mu/multivnc/package.nix                        | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/no/nordpass/package.nix                        | 4 ++--
 pkgs/by-name/nx/nx-libs/package.nix                         | 3 ++-
 pkgs/by-name/ol/olvid/package.nix                           | 4 ++--
 pkgs/by-name/om/omnissa-horizon-client/package.nix          | 2 +-
 pkgs/by-name/on/onboard/package.nix                         | 4 ++--
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix       | 4 ++--
 pkgs/by-name/op/open-vm-tools/package.nix                   | 4 ++--
 pkgs/by-name/op/openjfx/package.nix                         | 4 ++--
 pkgs/by-name/pe/pencil/package.nix                          | 4 ++--
 pkgs/by-name/pi/pixinsight/package.nix                      | 4 ++--
 pkgs/by-name/pl/plasticity/package.nix                      | 4 ++--
 pkgs/by-name/pl/plex-desktop/package.nix                    | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                       | 3 ++-
 pkgs/by-name/pl/plugdata/package.nix                        | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                       | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 6 +++---
 pkgs/by-name/pw/pwsafe/package.nix                          | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                          | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                         | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix              | 2 +-
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/re/react-native-debugger/package.nix           | 4 ++--
 pkgs/by-name/re/recaf-launcher/package.nix                  | 2 +-
 pkgs/by-name/re/remote-touchpad/package.nix                 | 4 ++--
 pkgs/by-name/re/renoise/package.nix                         | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                         | 4 ++--
 pkgs/by-name/ru/rustdesk-flutter/package.nix                | 4 ++--
 pkgs/by-name/ru/rustdesk/package.nix                        | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                  | 2 +-
 pkgs/by-name/sa/sawfish/package.nix                         | 4 ++--
 pkgs/by-name/sc/scilab-bin/package.nix                      | 3 ++-
 pkgs/by-name/sc/screenkey/package.nix                       | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                          | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                             | 4 ++--
 pkgs/by-name/sm/smartgit/package.nix                        | 4 ++--
 pkgs/by-name/sm/smartsynchronize/package.nix                | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 6 +++---
 pkgs/by-name/sn/snippetpixie/package.nix                    | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-sid/package.nix                    | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix                | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                    | 4 ++--
 pkgs/by-name/so/solvespace/package.nix                      | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                           | 4 ++--
 pkgs/by-name/st/staruml/package.nix                         | 4 ++--
 pkgs/by-name/st/stepmania/package.nix                       | 4 ++--
 pkgs/by-name/su/sunshine/package.nix                        | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                         | 4 ++--
 pkgs/by-name/te/teamspeak6-client/package.nix               | 4 ++--
 pkgs/by-name/te/tenacity/package.nix                        | 4 ++--
 pkgs/by-name/te/tetrd/package.nix                           | 4 ++--
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/tl/tlaplus-toolbox/package.nix                 | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                     | 6 +++---
 pkgs/by-name/to/touchegg/package.nix                        | 4 ++--
 pkgs/by-name/tr/transcribe/package.nix                      | 4 ++--
 pkgs/by-name/ud/udig/package.nix                            | 4 ++--
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/ur/urserver/package.nix                        | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                        | 4 ++--
 pkgs/by-name/ve/vesta-viewer/package.nix                    | 3 ++-
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vk/vk-messenger/package.nix                    | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix              | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/wa/wasistlos/package.nix                       | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/wemeet/package.nix                          | 4 ++--
 pkgs/by-name/we/weylus/package.nix                          | 3 ++-
 pkgs/by-name/wi/windterm/package.nix                        | 3 ++-
 pkgs/by-name/wo/workrave/package.nix                        | 4 ++--
 pkgs/by-name/wo/wox/package.nix                             | 4 ++--
 pkgs/by-name/wp/wpsoffice-cn/package.nix                    | 3 ++-
 pkgs/by-name/wp/wpsoffice/package.nix                       | 3 ++-
 pkgs/by-name/wx/wxGTK31/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxGTK32/package.nix                         | 4 ++--
 pkgs/by-name/wx/wxwidgets_3_3/package.nix                   | 4 ++--
 pkgs/by-name/x1/x11vnc/package.nix                          | 4 ++--
 pkgs/by-name/x2/x2x/package.nix                             | 4 ++--
 pkgs/by-name/xa/xautoclick/package.nix                      | 4 ++--
 pkgs/by-name/xa/xautomation/package.nix                     | 4 ++--
 pkgs/by-name/xc/xcape/package.nix                           | 4 ++--
 pkgs/by-name/xc/xclicker/package.nix                        | 4 ++--
 pkgs/by-name/xd/xdotool/package.nix                         | 4 ++--
 pkgs/by-name/xf/xfce4-clipman-plugin/package.nix            | 4 ++--
 pkgs/by-name/xf/xfce4-screenshooter/package.nix             | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                            | 4 ++--
 pkgs/by-name/xm/xmacro/package.nix                          | 4 ++--
 pkgs/by-name/xn/xnee/package.nix                            | 4 ++--
 pkgs/by-name/xn/xneur/package.nix                           | 4 ++--
 pkgs/by-name/xp/xp-pen-g430-driver/package.nix              | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                            | 3 ++-
 pkgs/by-name/xs/xsnow/package.nix                           | 3 ++-
 pkgs/by-name/xu/xunlei-uos/package.nix                      | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                           | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                         | 2 +-
 pkgs/by-name/zo/zotero-beta/package.nix                     | 4 ++--
 pkgs/by-name/zo/zotero/linux.nix                            | 4 ++--
 pkgs/desktops/enlightenment/efl/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                   | 4 ++--
 pkgs/desktops/mate/mate-netbook/default.nix                 | 4 ++--
 pkgs/desktops/mate/mate-session-manager/default.nix         | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix              | 4 ++--
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix   | 4 ++--
 pkgs/development/compilers/zulu/common.nix                  | 3 ++-
 pkgs/development/cuda-modules/packages/nsight_systems.nix   | 4 ++--
 pkgs/development/haskell-modules/configuration-nix.nix      | 4 ++--
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 pkgs/development/libraries/gstreamer/good/default.nix       | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix     | 4 ++--
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix  | 3 ++-
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix             | 2 +-
 pkgs/development/mobile/androidenv/tools.nix                | 2 +-
 pkgs/development/python-modules/wxpython/4.2.nix            | 4 ++--
 pkgs/development/ruby-modules/gem-config/default.nix        | 4 ++--
 pkgs/development/tools/nwjs/default.nix                     | 4 ++--
 pkgs/kde/plasma/plasma-workspace/default.nix                | 4 ++--
 .../os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix | 4 ++--
 pkgs/servers/misc/qremotecontrol-server/default.nix         | 4 ++--
 pkgs/servers/pulseaudio/default.nix                         | 4 ++--
 pkgs/tools/X11/virtualgl/lib.nix                            | 4 ++--
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix               | 4 ++--
 .../tools/inputmethods/ibus-engines/ibus-bamboo/default.nix | 4 ++--
 pkgs/tools/misc/antimicrox/default.nix                      | 4 ++--
 pkgs/tools/misc/qjoypad/default.nix                         | 4 ++--
 pkgs/tools/security/keybase/gui.nix                         | 4 ++--
 pkgs/top-level/perl-packages.nix                            | 2 +-
 268 files changed, 533 insertions(+), 505 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index 89ca6b27b1cb..44e4976a85bb 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -20,6 +20,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxtst,
   libxcursor,
   libx11,
   libxcb,
@@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxcursor
     libx11
-    xorg.libXtst
+    libxtst
     libxkbcommon
     pipewire
     pulseaudio
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 6221e2c91444..ff2437b0d6a3 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -27,6 +27,7 @@
   xcb-imdkit,
   xdg-utils,
   xorg,
+  libxtst,
   libxcursor,
   libx11,
   libxcb,
@@ -70,7 +71,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxcursor
     libx11
-    xorg.libXtst
+    libxtst
     libxkbcommon
     libudev-zero
     pango
diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 57b65e7480fb..5b12f898d5a2 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -30,7 +30,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   makeFontsConf,
   makeWrapper,
   ncurses5,
@@ -110,7 +110,7 @@ let
             libxext
             libxi
             libxrender
-            libXtst
+            libxtst
             libx11
 
             # Support multiple monitors
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index cbd8bc6db9ec..5a64077be861 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -52,7 +52,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   makeWrapper,
   ncurses5,
   nspr,
@@ -144,7 +144,7 @@ let
             libxext
             libxi
             libxrender
-            libXtst
+            libxtst
             libsecret
 
             # No crash, but attempted to load at startup
diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index 7185d196f7c3..b43949c12542 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -11,7 +11,7 @@
   glib,
   glib-networking,
   gtk,
-  libXtst,
+  libxtst,
   libsecret,
   gsettings-desktop-schemas,
   webkitgtk_4_1,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     jdk
     libx11
     libxrender
-    libXtst
+    libxtst
     libsecret
     zlib
   ]
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
           [
             glib
             gtk
-            libXtst
+            libxtst
             libsecret
           ]
           ++ lib.optional (webkitgtk_4_1 != null) webkitgtk_4_1
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 957391ff429d..a707927a54b4 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -11,7 +11,7 @@
   zlib,
   glib,
   gtk3,
-  libXtst,
+  libxtst,
   jdk,
   gsettings-desktop-schemas,
   webkitgtk_4_1 ? null, # for internal web browser
@@ -62,7 +62,7 @@ let
       jdk
       glib
       gtk
-      libXtst
+      libxtst
       gsettings-desktop-schemas
       webkitgtk_4_1
       makeWrapper
diff --git a/pkgs/applications/editors/sublime/4/common.nix b/pkgs/applications/editors/sublime/4/common.nix
index b0bbe65a255f..465af78d039b 100644
--- a/pkgs/applications/editors/sublime/4/common.nix
+++ b/pkgs/applications/editors/sublime/4/common.nix
@@ -9,7 +9,7 @@
   fetchurl,
   stdenv,
   lib,
-  xorg,
+  libxtst,
   libx11,
   glib,
   libglvnd,
@@ -51,7 +51,7 @@ let
 
   neededLibraries = [
     libx11
-    xorg.libXtst
+    libxtst
     glib
     libglvnd
     openssl_1_1
diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 5740b79c544c..2c6d63d0e918 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -12,7 +12,7 @@
   libdatrie,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
   makeWrapper,
   pixman,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libdatrie
     libxkbcommon
     libepoxy
-    libXtst
+    libxtst
     pixman
     libpthread-stubs
     gtkmm3
diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index f68917b97981..a511305d4967 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -10,7 +10,7 @@
   qttools,
   qtdeclarative,
   libxfixes,
-  libXtst,
+  libxtst,
   qtwayland,
   wayland,
   pkg-config,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     qttools
     qtdeclarative
     libxfixes
-    libXtst
+    libxtst
     qtwayland
     wayland
     kdePackages.kconfig
diff --git a/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix b/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
index 37a684e4988b..10a0d0c1d3ef 100644
--- a/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corekeyboard/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   qt6,
-  xorg,
+  libxtst,
   libx11,
   cmake,
   ninja,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     qt6.qtbase
-    xorg.libXtst
+    libxtst
     libx11
     libcprime
     libcsys
diff --git a/pkgs/applications/misc/goldendict-ng/default.nix b/pkgs/applications/misc/goldendict-ng/default.nix
index 4539c3606639..3083af21c1da 100644
--- a/pkgs/applications/misc/goldendict-ng/default.nix
+++ b/pkgs/applications/misc/goldendict-ng/default.nix
@@ -16,7 +16,7 @@
   fmt,
   bzip2,
   libiconv,
-  libXtst,
+  libxtst,
   qtbase,
   qtsvg,
   qtwebengine,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     hunspell
     xz
     lzo
-    libXtst
+    libxtst
     bzip2
     libiconv
     opencc
diff --git a/pkgs/applications/misc/goldendict/default.nix b/pkgs/applications/misc/goldendict/default.nix
index 672a300a6c2c..06cff3872060 100644
--- a/pkgs/applications/misc/goldendict/default.nix
+++ b/pkgs/applications/misc/goldendict/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  libXtst,
+  libxtst,
   libvorbis,
   hunspell,
   lzo,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     qtx11extras
-    libXtst
+    libxtst
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     bzip2
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index 69f616ec8c89..b96f315f7a9c 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -15,7 +15,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libei,
   libportal,
   openssl,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     avahi
     libx11
     libxext
-    libXtst
+    libxtst
     libxinerama
     libxrandr
     libxdmcp
diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
index d80e8db43610..77c41b7093f4 100644
--- a/pkgs/applications/misc/maliit-framework/default.nix
+++ b/pkgs/applications/misc/maliit-framework/default.nix
@@ -17,7 +17,7 @@
   pcre,
   util-linux,
   wayland,
-  xorg,
+  libxtst,
   libxdmcp,
 
   cmake,
@@ -51,7 +51,7 @@ mkDerivation {
     util-linux
     wayland
     libxdmcp
-    xorg.libXtst
+    libxtst
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 1ec43b4f586c..08f2bf8bc401 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -43,7 +43,7 @@
   tinyxml,
   util-linux,
   wxGTK32,
-  xorg,
+  libxtst,
   libxdmcp,
   xz,
 }:
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsepol
     util-linux
     libxdmcp
-    xorg.libXtst
+    libxtst
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
     elfutils
diff --git a/pkgs/applications/misc/qMasterPassword/default.nix b/pkgs/applications/misc/qMasterPassword/default.nix
index 4ee192323d5f..d7078b2be9c9 100644
--- a/pkgs/applications/misc/qMasterPassword/default.nix
+++ b/pkgs/applications/misc/qMasterPassword/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   cmake,
   qtbase,
   qttools,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals x11Support [
     libx11
-    libXtst
+    libxtst
   ];
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/applications/misc/rescuetime/default.nix b/pkgs/applications/misc/rescuetime/default.nix
index 8a7a3313aa0e..b9ac4f89573e 100644
--- a/pkgs/applications/misc/rescuetime/default.nix
+++ b/pkgs/applications/misc/rescuetime/default.nix
@@ -5,7 +5,7 @@
   dpkg,
   patchelf,
   qt5,
-  libXtst,
+  libxtst,
   libxext,
   libx11,
   mkDerivation,
@@ -50,7 +50,7 @@ mkDerivation rec {
       --set-rpath "${
         lib.makeLibraryPath [
           qt5.qtbase
-          libXtst
+          libxtst
           libxext
           libx11
           libxscrnsaver
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 44ddebd104f1..54ea97be63d6 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -61,7 +61,7 @@
   dbus-glib,
   libxscrnsaver,
   libxcursor,
-  libXtst,
+  libxtst,
   libxshmfence,
   libGLU,
   libGL,
@@ -359,7 +359,7 @@ let
       dbus-glib
       libxscrnsaver
       libxcursor
-      libXtst
+      libxtst
       libxshmfence
       libGLU
       libGL
@@ -419,7 +419,7 @@ let
       dbus-glib
       libxscrnsaver
       libxcursor
-      libXtst
+      libxtst
       libxshmfence
       libGLU
       libGL
diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index 7780edc2f9d9..2186453baef9 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -9,7 +9,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -92,7 +92,7 @@ stdenv.mkDerivation {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
   runtimeDependencies = [
     curl
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index d1cab0309a90..c867158d90e1 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -42,7 +42,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   libgbm,
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxi
       libxrandr
       libxrender
-      libXtst
+      libxtst
       nspr
       libxcb
       pango
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index bce796b8aa10..7860b34a040d 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -5,7 +5,7 @@
   wrapGAppsHook3,
   autoPatchelfHook,
   dpkg,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (
       libxfixes
       libxrender
       libx11
-      xorg.libXtst
+      libxtst
       libxscrnsaver
       libgbm
       gtk3
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index 8497b26040f8..187b1a8c1219 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -14,7 +14,7 @@
   crc32c,
   libvpx,
   libx11,
-  libXtst,
+  libxtst,
   libxcomposite,
   libxdamage,
   libxext,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXtst
+    libxtst
     libxcomposite
     libxdamage
     libxext
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 714b7f7290e0..5bbfac28b0ac 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -65,7 +65,7 @@
   tzdata,
   which,
   woff2,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxmu,
@@ -213,7 +213,7 @@ stdenv.mkDerivation rec {
     libxscrnsaver
     libxaw
     libxmu
-    xorg.libXtst
+    libxtst
     zlib
   ];
 
@@ -231,7 +231,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxmu
     libxrender
-    xorg.libXtst
+    libxtst
     libxcb
     xdpyinfo
     xprop
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 60f614fe2b92..7e8864a7f4fe 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -13,7 +13,7 @@
   libx11,
   libxext,
   libxdamage,
-  libXtst,
+  libxtst,
   libsm,
   libxfixes,
   coreutils,
@@ -131,7 +131,7 @@ mkDerivation rec {
         libx11
         libxext
         libxdamage
-        libXtst
+        libxtst
         libsm
         libxfixes
         dbus
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 3859c174875f..2143a78cfa59 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -38,7 +38,7 @@
   jdk21,
   ant,
   cups,
-  xorg,
+  libxtst,
   libxi,
   libxinerama,
   libxext,
@@ -447,7 +447,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxext
       libxi
       libxinerama
-      xorg.libXtst
+      libxtst
       libabw
       libargon2
       libatomic_ops
diff --git a/pkgs/applications/science/math/cplex/default.nix b/pkgs/applications/science/math/cplex/default.nix
index b778ec64e230..abbb0ce62309 100644
--- a/pkgs/applications/science/math/cplex/default.nix
+++ b/pkgs/applications/science/math/cplex/default.nix
@@ -15,7 +15,7 @@
   sqlite,
   unixODBC,
   gtk2,
-  xorg,
+  libxtst,
   glibcLocales,
   releasePath ? null,
 }:
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     gtk2
     sqlite
     unixODBC
-    xorg.libXtst
+    libxtst
     glibcLocales
   ];
 
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
         gtk2
         gtk3
         libsecret
-        xorg.libXtst
+        libxtst
       ];
     in
     ''
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 2139673cfd47..69a276ba762c 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -16,7 +16,7 @@
   openssl,
   unixODBC,
   xkeyboard_config,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxmu,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libGLU
     libx11
     libxext
-    xorg.libXtst
+    libxtst
     libxi
     libxmu
     libxrender
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 10d920530599..186dd9cf8ccc 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -13,7 +13,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libinput,
   libxcb,
   libxkbcommon,
@@ -55,7 +55,7 @@ let
       libxi
       libxrandr
       libxrender
-      libXtst
+      libxtst
       libinput
       libxcb
       libxkbcommon
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index a26ab310d81a..8e25938559cb 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -99,7 +99,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxfixes,
   xdpyinfo,
   libxdmcp,
@@ -358,7 +358,7 @@ stdenv.mkDerivation (
       libxdmcp
       libxinerama
       libxrandr.dev
-      libXtst
+      libxtst
       libxfixes
     ]
     ++ lib.optional dbusSupport dbus
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index e4b297123c02..09d82f1ea255 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -8,6 +8,7 @@
   obs-studio,
   qtbase,
   xorg,
+  libxtst,
   libxi,
   libxinerama,
   libxext,
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxdmcp
-    xorg.libXtst
+    libxtst
     libxext
     libxi
     xorg.libXt
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 4536d3f6b356..006b2635f597 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -24,7 +24,7 @@
   libgbm,
   nss,
   nspr,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     libxrandr
     libxrender
     libxscrnsaver
-    xorg.libXtst
+    libxtst
     makeWrapper
     wrapGAppsHook3
   ];
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 724b17279e59..f930dd98336b 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -140,7 +140,7 @@ rec {
       pkgs: with pkgs; [
         desktop-file-utils
         libxcomposite
-        xorg.libXtst
+        libxtst
         libxrandr
         libxext
         libx11
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 38cc4c5cdf4d..beb8a7af1795 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxtst,
   libxrender,
   libxi,
   libxft,
@@ -575,7 +576,7 @@ buildStdenv.mkDerivation {
       libxi
       libxrender
       xorg.libXt
-      xorg.libXtst
+      libxtst
       pixman
       xorgproto
       zlib
diff --git a/pkgs/by-name/_1/_1fps/package.nix b/pkgs/by-name/_1/_1fps/package.nix
index 9c95f6eac0fa..bd2dda9dd807 100644
--- a/pkgs/by-name/_1/_1fps/package.nix
+++ b/pkgs/by-name/_1/_1fps/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  xorg,
+  libxtst,
   libxi,
   libx11,
   stdenv,
@@ -24,7 +24,7 @@ buildGoModule rec {
 
   buildInputs = [
     libx11
-    xorg.libXtst
+    libxtst
     libxi
   ];
 
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index e41e4e577cd6..201264ba157b 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -8,7 +8,7 @@
   cmake,
   pkg-config,
   alsa-lib,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxinerama,
@@ -113,7 +113,7 @@ stdenv.mkDerivation {
     libxinerama
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxdmcp
     libGLU
     libjack2
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 7077277d0d9c..a755e1f0fed3 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -44,7 +44,7 @@
   libxdmcp,
   libxkbcommon,
   libxml2,
-  libXtst,
+  libxtst,
   llvmPackages,
   openexr,
   openjpeg,
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     libxdmcp
     libxkbcommon
     libxml2
-    libXtst
+    libxtst
     openexr
     openjpeg
     osm-gps-map
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 3cea80fb384f..426f9f6c6e5a 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxmu,
@@ -84,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxmu
     libxrandr
-    xorg.libXtst
+    libxtst
     xorg.libXt
     libice
     libsm
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index ae4b53f707ea..baf8eca6ddf2 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -36,7 +36,7 @@
   stdenv,
   systemd,
   xdg-utils,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -91,7 +91,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxkbfile
     libxshmfence
     zlib
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 41cdc2b316bc..a4506b3c0a26 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -12,7 +12,7 @@
   lerc,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
   pixman,
   libpthread-stubs,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     lerc
     libxkbcommon
     libepoxy
-    libXtst
+    libxtst
     pixman
     libpthread-stubs
     gtkmm3
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 4928b9753fca..03f71f16e5fa 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -19,7 +19,7 @@
   dconf,
   libx11,
   libxml2,
-  libXtst,
+  libxtst,
   libxi,
   libxext,
   gnome,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libx11
     libxml2
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
-    libXtst
+    libxtst
     libxi
     # libXext is a transitive dependency of libxi
     libxext
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 1bf497fe70f1..f0ec6da3a80d 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -42,7 +42,7 @@
   dbus,
   libepoxy,
   libxdmcp,
-  libXtst,
+  libxtst,
   libpthread-stubs,
   libsbsms_2_3_0,
   libselinux,
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libepoxy
     libxdmcp
-    libXtst
+    libxtst
     libpthread-stubs
     libxkbcommon
     libselinux
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index f7072307e09d..6845d24ac124 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -21,7 +21,7 @@
   expat,
   udev,
   adwaita-icon-theme,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxrender
-    xorg.libXtst
+    libxtst
     libxscrnsaver
     libuuid
     libdrm
diff --git a/pkgs/by-name/bi/bitwig-studio3/package.nix b/pkgs/by-name/bi/bitwig-studio3/package.nix
index 216e0364439c..9227ac3f4c5d 100644
--- a/pkgs/by-name/bi/bitwig-studio3/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio3/package.nix
@@ -10,6 +10,7 @@
   gtk3,
   lib,
   xorg,
+  libxtst,
   libxcursor,
   libx11,
   libxcb,
@@ -53,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.xcbutil
     xorg.xcbutilwm
     zlib
-    xorg.libXtst
+    libxtst
     libxkbcommon
     pulseaudio
     libjack2
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index b33d40f4cc64..e9bac8137221 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -33,7 +33,7 @@
   udev,
   unzip,
   xdg-utils,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxkbfile
     libxshmfence
   ];
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 747ba5573a11..7104061ddd32 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -31,7 +31,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libkrb5,
   libuuid,
@@ -123,7 +123,7 @@ let
     libxrandr
     libxrender
     libxshmfence
-    libXtst
+    libxtst
     libuuid
     libgbm
     nspr
diff --git a/pkgs/by-name/bu/bucklespring-libinput/package.nix b/pkgs/by-name/bu/bucklespring-libinput/package.nix
index 8bbe4f5131d3..71fb6aa0df6c 100644
--- a/pkgs/by-name/bu/bucklespring-libinput/package.nix
+++ b/pkgs/by-name/bu/bucklespring-libinput/package.nix
@@ -11,7 +11,7 @@
 
   openal,
   alure,
-  libXtst,
+  libxtst,
   libx11,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     alure
   ]
   ++ lib.optionals legacy [
-    libXtst
+    libxtst
     libx11
   ]
   ++ lib.optionals (!legacy) [ libinput ];
diff --git a/pkgs/by-name/ca/caribou/package.nix b/pkgs/by-name/ca/caribou/package.nix
index 63138073731b..34495183e9b9 100644
--- a/pkgs/by-name/ca/caribou/package.nix
+++ b/pkgs/by-name/ca/caribou/package.nix
@@ -12,7 +12,7 @@
   python3,
   libxml2,
   libxklavier,
-  libXtst,
+  libxtst,
   gtk2,
   intltool,
   libxslt,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     dbus
     pythonEnv
     python3.pkgs.pygobject3
-    libXtst
+    libxtst
     gtk2
   ];
 
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index b1250eb64284..fac85cd36a82 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -17,7 +17,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libdatrie,
   libjack2,
   libpsl,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libdatrie
     libjack2
     libpsl
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index ffed1b1c1551..c7524b7588dc 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -16,7 +16,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libdatrie,
   libjack2,
   libpsl,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libdatrie
     libjack2
     libpsl
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 8445ba1cb392..6167b605a5a7 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -17,7 +17,7 @@
   systemd,
   wrapGAppsHook3,
   xapp,
-  xorg,
+  libxtst,
   libxrender,
   libxext,
   libxcomposite,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
 
     systemd
 
-    xorg.libXtst
+    libxtst
     libxrender
     xtrans
 
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index d9769300e661..436a59a3cea7 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -22,7 +22,7 @@
   json-glib,
   libsecret,
   libstartup_notification,
-  libXtst,
+  libxtst,
   libxdamage,
   libgbm,
   muffin,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     json-glib
     libsecret
     libstartup_notification
-    libXtst
+    libxtst
     libxdamage
     libgbm
     muffin
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index c1a8af071f4d..5870dd3fc2b8 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -102,7 +103,7 @@ let
       libxi
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       libxcb
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 463351134278..77ed45f951ae 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   zlib,
-  xorg,
+  libxtst,
   libxrender,
   libxi,
   libxext,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    xorg.libXtst
+    libxtst
     libxrender
     freetype
     jdk17
diff --git a/pkgs/by-name/co/conduktor/package.nix b/pkgs/by-name/co/conduktor/package.nix
index a84c63fc6789..ee86a659cacd 100644
--- a/pkgs/by-name/co/conduktor/package.nix
+++ b/pkgs/by-name/co/conduktor/package.nix
@@ -10,7 +10,7 @@
   pango,
   cairo,
   gdk-pixbuf,
-  xorg,
+  libxtst,
   makeBinaryWrapper,
   makeDesktopItem,
   copyDesktopItems,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
           pango
           cairo
           gdk-pixbuf
-          xorg.libXtst
+          libxtst
         ]
       } \
        --add-flags "--module-path ${openjfx_jdk}/lib --add-modules=javafx.controls,javafx.fxml"
diff --git a/pkgs/by-name/co/cov-build/package.nix b/pkgs/by-name/co/cov-build/package.nix
index 25fc23095665..c753437bb0ac 100644
--- a/pkgs/by-name/co/cov-build/package.nix
+++ b/pkgs/by-name/co/cov-build/package.nix
@@ -8,7 +8,7 @@
   alsa-lib,
   libxcrypt-legacy,
   lttng-ust_2_12,
-  xorg,
+  libxtst,
   libxrender,
   libxext,
   zlib,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     lttng-ust_2_12
     libxext
     libxrender
-    xorg.libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index 5d376f293378..dc2f55303da9 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -28,7 +28,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   gtkmm3,
 }:
 
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
   ];
 
   preFixup = ''
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index f0675031b854..630daf364b6f 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [
diff --git a/pkgs/by-name/da/daktilo/package.nix b/pkgs/by-name/da/daktilo/package.nix
index 7f2ee68a3621..ca4158b7b718 100644
--- a/pkgs/by-name/da/daktilo/package.nix
+++ b/pkgs/by-name/da/daktilo/package.nix
@@ -6,7 +6,7 @@
   unixtools,
   pkg-config,
   alsa-lib,
-  xorg,
+  libxtst,
   libxi,
   libx11,
 }:
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
     alsa-lib
     libx11
     libxi
-    xorg.libXtst
+    libxtst
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 8639e7d21d08..2b4961f70f24 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -70,7 +70,7 @@
   libx11,
   libxdmcp,
   libxkbcommon,
-  libXtst,
+  libxtst,
   ocl-icd,
   # Darwin only
   gtk-mac-integration,
@@ -156,7 +156,7 @@ stdenv.mkDerivation rec {
     libx11
     libxdmcp
     libxkbcommon
-    libXtst
+    libxtst
     ocl-icd
     util-linux
   ]
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 8d41b67ad0b6..5fe58bce4678 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -247,7 +248,7 @@ buildFHSEnv {
       libxrandr
       libxrender
       xorg.libXt
-      xorg.libXtst
+      libxtst
       xorg.libXxf86vm
       libxcb
       xorg.xcbutil
diff --git a/pkgs/by-name/da/davmail/package.nix b/pkgs/by-name/da/davmail/package.nix
index dde7d21c8e6e..c4deac4af9bb 100644
--- a/pkgs/by-name/da/davmail/package.nix
+++ b/pkgs/by-name/da/davmail/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   ant,
   jdk,
-  libXtst,
+  libxtst,
   coreutils,
   gnugrep,
   zulu,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           glib
           gtk'
-          libXtst
+          libxtst
         ]
       }
 
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index fb163dbfc246..e391c3410856 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -10,7 +10,7 @@
   libportal,
   libx11,
   libxkbfile,
-  libXtst,
+  libxtst,
   libxinerama,
   libxi,
   libxrandr,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxi
     libxrandr
-    libXtst
+    libxtst
     libxkbcommon
     pugixml
     gdk-pixbuf
diff --git a/pkgs/by-name/di/diodon/package.nix b/pkgs/by-name/di/diodon/package.nix
index c65646b31a16..e487fd5d4f4b 100644
--- a/pkgs/by-name/di/diodon/package.nix
+++ b/pkgs/by-name/di/diodon/package.nix
@@ -14,7 +14,7 @@
   xvfb-run,
   libayatana-appindicator,
   libpeas,
-  libXtst,
+  libxtst,
   zeitgeist,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libayatana-appindicator
     libpeas
-    libXtst
+    libxtst
     zeitgeist
   ];
 
diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
index fd090b4c6873..a18a7baff43b 100644
--- a/pkgs/by-name/e-/e-search/package.nix
+++ b/pkgs/by-name/e-/e-search/package.nix
@@ -27,6 +27,7 @@
   pango,
   pangomm,
   xorg,
+  libxtst,
   libxrandr,
   libx11,
   libxcb,
@@ -114,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxrandr
     xorg.libXt
-    xorg.libXtst
+    libxtst
     libxcb
     zlib
   ];
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index d698bf870a5d..1bd1223b828d 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -9,7 +9,7 @@
   lib,
   libx11,
   libxrender,
-  libXtst,
+  libxtst,
   makeDesktopItem,
   makeWrapper,
   shared-mime-info,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           glib
           gtk3
-          libXtst
+          libxtst
           webkitgtk_4_1
         ]
       } \
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     jdk
     libx11
     libxrender
-    libXtst
+    libxtst
     zlib
     shared-mime-info
     webkitgtk_4_1
diff --git a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
index 5ad1957f3b8b..52cc141e5261 100644
--- a/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
+++ b/pkgs/by-name/ed/ed-odyssey-materials-helper/package.nix
@@ -6,7 +6,7 @@
   jdk25,
   wrapGAppsHook3,
   libXxf86vm,
-  libXtst,
+  libxtst,
   libglvnd,
   glib,
   alsa-lib,
@@ -101,7 +101,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           libXxf86vm
           glib
-          libXtst
+          libxtst
           libglvnd
           alsa-lib
           ffmpeg
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 4d6c64304632..9b3e4854410e 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -147,7 +147,7 @@ buildFHSEnv {
       libxcursor
       libxi
       libxrender
-      xorg.libXtst
+      libxtst
 
       # for running Electron before 10.0.0 inside
       libxscrnsaver
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index 025ad1924c8b..ae57a8f24ea2 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -35,7 +35,7 @@
   orc,
   udev,
   util-linux,
-  xorg,
+  libxtst,
   libxdmcp,
   zstd,
 }:
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linux
     zstd
     libxdmcp
-    xorg.libXtst
+    libxtst
   ];
 
   # Disable building of doc/reference since it requires network connection to render XML to HTML
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 7c694518394a..84130cbcb7aa 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcb,
   libxi,
-  libXtst,
+  libxtst,
   libnotify,
   libxkbcommon,
   libpng,
@@ -83,7 +83,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals x11Support [
     libxi
-    libXtst
+    libxtst
     libx11
     libxcb
     xclip
diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
index 39b24e465d3b..a76c544577bd 100644
--- a/pkgs/by-name/eu/eudic/package.nix
+++ b/pkgs/by-name/eu/eudic/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxscrnsaver,
   libxext,
-  libXtst,
+  libxtst,
   libuuid,
   libsecret,
   xdg-utils,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxscrnsaver
     libxext
-    libXtst
+    libxtst
     libuuid
     libsecret
     xdg-utils
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 25e4e4458dfd..998a94578efb 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -12,7 +12,7 @@
   atk,
   cairo,
   gdk-pixbuf,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxi
         libxrender
         libxshmfence
-        xorg.libXtst
+        libxtst
         xorg_sys_opengl
         util-linux
         libxrandr
diff --git a/pkgs/by-name/fa/fastmail-desktop/linux.nix b/pkgs/by-name/fa/fastmail-desktop/linux.nix
index 34268dcfbc02..ca24c16f02d2 100644
--- a/pkgs/by-name/fa/fastmail-desktop/linux.nix
+++ b/pkgs/by-name/fa/fastmail-desktop/linux.nix
@@ -12,7 +12,7 @@
   makeWrapper,
   electron,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libappindicator,
   libgcc,
   musl,
@@ -43,7 +43,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   libPath = lib.makeLibraryPath [
     libxscrnsaver
-    libXtst
+    libxtst
     libappindicator
   ];
 
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 1bec87947768..5fa3f592c1ae 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -30,7 +30,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libappindicator-gtk3,
   libcxx,
   libdbusmenu,
@@ -105,7 +105,7 @@ let
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libappindicator-gtk3
     libcxx
     libdbusmenu
@@ -153,7 +153,7 @@ stdenv.mkDerivation {
     alsa-lib
     cups
     libxdamage
-    libXtst
+    libxtst
     libdrm
     libgcrypt
     libpulseaudio
diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
index 10514ec51d32..35b874442f70 100644
--- a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
+++ b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
@@ -8,7 +8,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index e1a96413a5c5..ae8cb38638ee 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -28,7 +28,7 @@
   libxinerama,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libXv,
   libxkbcommon,
   libxkbfile,
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libXv
     libjpeg_turbo
     libkrb5
diff --git a/pkgs/by-name/ga/gamehub/package.nix b/pkgs/by-name/ga/gamehub/package.nix
index 0cdae05284f4..c5f3ede58a80 100644
--- a/pkgs/by-name/ga/gamehub/package.nix
+++ b/pkgs/by-name/ga/gamehub/package.nix
@@ -16,7 +16,7 @@
   sqlite,
   # webkitgtk_4_0,
   libmanette,
-  libXtst,
+  libxtst,
   wrapGAppsHook3,
 }:
 
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libgee
     libmanette
     libsoup_2_4
-    libXtst
+    libxtst
     sqlite
     # webkitgtk_4_0
   ];
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index e1a2ae5960ee..380127d09286 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxtst,
   libxres,
   libxrender,
   libxmu,
@@ -161,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxmu
       libxrender
       libxres
-      xorg.libXtst
+      libxtst
       xorg.libXxf86vm
       libavif
       libdrm
diff --git a/pkgs/by-name/ge/geis/package.nix b/pkgs/by-name/ge/geis/package.nix
index 5381c13dcf8f..540c84ca8446 100644
--- a/pkgs/by-name/ge/geis/package.nix
+++ b/pkgs/by-name/ge/geis/package.nix
@@ -13,7 +13,7 @@
   gobject-introspection,
   grail,
   gtk3,
-  xorg,
+  libxtst,
   libxi,
   libxext,
   libx11,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxi
-    xorg.libXtst
+    libxtst
     pango
     python3Packages.python
     xorgserver
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 0b9de2ad9faf..4f39281009ae 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -36,7 +36,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libgbm,
   libgnome-keyring,
@@ -118,7 +118,7 @@ let
       glib
       libxscrnsaver
       libxkbfile
-      libXtst
+      libxtst
       nss
       nspr
       cups
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 86ef05175e34..16eeccf16da1 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -38,7 +38,7 @@
   libxrender,
   libxscrnsaver,
   libxshmfence,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -143,7 +143,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/gr/grail/package.nix b/pkgs/by-name/gr/grail/package.nix
index 59b7487b4d60..b7d13c2bc205 100644
--- a/pkgs/by-name/gr/grail/package.nix
+++ b/pkgs/by-name/gr/grail/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   fetchurl,
   pkg-config,
-  xorg,
+  libxtst,
   libxi,
   libxfixes,
   libxext,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals enableX11 [
     libx11
-    xorg.libXtst
+    libxtst
     libxext
     libxi
     libxfixes
diff --git a/pkgs/by-name/ha/hakuneko/package.nix b/pkgs/by-name/ha/hakuneko/package.nix
index 41ff2d0a2d9a..06aad1b99b05 100644
--- a/pkgs/by-name/ha/hakuneko/package.nix
+++ b/pkgs/by-name/ha/hakuneko/package.nix
@@ -12,7 +12,7 @@
   nss,
   nspr,
   systemd,
-  xorg,
+  libxtst,
   libxscrnsaver,
 }:
 let
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     nss
     nspr
     libxscrnsaver
-    xorg.libXtst
+    libxtst
     systemd
   ];
 
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 140e5798987a..9c843edc3f40 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -26,7 +26,7 @@
   libthai,
   libxkbcommon,
   libxdmcp,
-  libXtst,
+  libxtst,
   pcre2,
   sqlite,
   util-linux,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     util-linux
     libxdmcp
-    libXtst
+    libxtst
     vulkan-headers
     wayland
   ];
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 1e5aa30f2f47..c9864f6a7dad 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -30,7 +30,7 @@
   gdk-pixbuf,
   pango,
   cairo,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -81,7 +81,7 @@ let
     libxfixes
     libxi
     libxrender
-    xorg.libXtst
+    libxtst
     libxrandr
     ffmpeg
     http-parser
diff --git a/pkgs/by-name/hi/hime/package.nix b/pkgs/by-name/hi/hime/package.nix
index 82573a063ef3..c5b4485c60e6 100644
--- a/pkgs/by-name/hi/hime/package.nix
+++ b/pkgs/by-name/hi/hime/package.nix
@@ -6,7 +6,7 @@
   gtk2,
   gtk3,
   qt5,
-  libXtst,
+  libxtst,
   lib,
   libchewing,
   unixtools,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     unixtools.whereis
   ];
   buildInputs = [
-    libXtst
+    libxtst
     gtk2
     gtk3
     qt5.qtbase
diff --git a/pkgs/by-name/hm/hmcl/package.nix b/pkgs/by-name/hm/hmcl/package.nix
index dbd555947dfc..3e134b529d7f 100644
--- a/pkgs/by-name/hm/hmcl/package.nix
+++ b/pkgs/by-name/hm/hmcl/package.nix
@@ -24,6 +24,7 @@
     jdk17
   ],
   xorg,
+  libxtst,
   libxrandr,
   libxext,
   libxcursor,
@@ -148,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxcursor
     libxrandr
-    xorg.libXtst
+    libxtst
     libpulseaudio
     wayland
     alsa-lib
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 1833b8db7354..2f93428d93b6 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -55,7 +55,7 @@ buildFHSEnv {
       libxrender
       libxcomposite
       libxdamage
-      xorg.libXtst
+      libxtst
       libxcb
       libxscrnsaver
       libxrandr
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 548c51348dcd..bc8b874c38d9 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -21,7 +21,7 @@
   libxfixes,
   libxrender,
   libx11,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   libxcb,
   nss,
@@ -62,7 +62,7 @@ let
     libxcb
     libxrender
     libx11
-    libXtst
+    libxtst
     libxscrnsaver
     nss
     nspr
diff --git a/pkgs/by-name/id/ideogram/package.nix b/pkgs/by-name/id/ideogram/package.nix
index a504ea360686..7cb5784d2640 100644
--- a/pkgs/by-name/id/ideogram/package.nix
+++ b/pkgs/by-name/id/ideogram/package.nix
@@ -13,7 +13,7 @@
   libgee,
   pantheon,
   desktop-file-utils,
-  xorg,
+  libxtst,
   libx11,
   wrapGAppsHook3,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libgee
     pantheon.granite
     libx11
-    xorg.libXtst
+    libxtst
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 0cbaabe46a1b..061686d4f6b5 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -7,7 +7,7 @@
   libxi,
   libxmu,
   libXt,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
     libxi
     libxmu
     libXt
-    libXtst
+    libxtst
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ip/ipmiview/package.nix b/pkgs/by-name/ip/ipmiview/package.nix
index 9221c2a033bc..4761fd92fa96 100644
--- a/pkgs/by-name/ip/ipmiview/package.nix
+++ b/pkgs/by-name/ip/ipmiview/package.nix
@@ -11,7 +11,7 @@
   gcc-unwrapped,
   iputils,
   psmisc,
-  xorg,
+  libxtst,
   libxrender,
   libxi,
   libxext,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
           libx11
           libxext
           libxrender
-          xorg.libXtst
+          libxtst
           libxi
         ]
       }" ./jre/lib/libawt_xawt.so
diff --git a/pkgs/by-name/ip/ipscan/package.nix b/pkgs/by-name/ip/ipscan/package.nix
index 9180269a4e4c..8497ae57c9cf 100644
--- a/pkgs/by-name/ip/ipscan/package.nix
+++ b/pkgs/by-name/ip/ipscan/package.nix
@@ -6,7 +6,7 @@
   jre,
   swt,
   makeWrapper,
-  xorg,
+  libxtst,
   dpkg,
   gtk3,
   glib,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : "$out/lib/:${
         lib.makeLibraryPath [
           swt
-          xorg.libXtst
+          libxtst
           gtk3
           glib
         ]
diff --git a/pkgs/by-name/it/itgmania/package.nix b/pkgs/by-name/it/itgmania/package.nix
index cbb5a65e8b50..5883d16b1bac 100644
--- a/pkgs/by-name/it/itgmania/package.nix
+++ b/pkgs/by-name/it/itgmania/package.nix
@@ -15,7 +15,7 @@
   libpulseaudio,
   libusb-compat-0_1,
   libvorbis,
-  libXtst,
+  libxtst,
   udev,
   makeWrapper,
   makeDesktopItem,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpulseaudio
     libusb-compat-0_1
     libvorbis
-    libXtst
+    libxtst
     udev
   ];
 
diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
index b32d1573ac61..e41386949f13 100644
--- a/pkgs/by-name/ja/jameica/package.nix
+++ b/pkgs/by-name/ja/jameica/package.nix
@@ -11,7 +11,7 @@
   jre,
   gtk3,
   glib,
-  libXtst,
+  libxtst,
 }:
 
 let
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
     glib
-    libXtst
+    libxtst
   ];
 
   dontWrapGApps = true;
diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index 0864647b7fd0..be341c2d40bf 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -9,7 +9,7 @@
   libpng,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   zlib,
   electron,
 }:
@@ -37,7 +37,7 @@ buildNpmPackage rec {
     libpng
     libx11
     libxi
-    libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
index 3fef559f70f5..71c8986e3be7 100644
--- a/pkgs/by-name/ju/juce/package.nix
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -25,7 +25,7 @@
   lerc,
   libxkbcommon,
   libepoxy,
-  libXtst,
+  libxtst,
   sqlite,
   fontconfig,
   versionCheckHook,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsepol
     libxdmcp
     libxkbcommon
-    libXtst
+    libxtst
   ];
 
   propagatedBuildInputs = [ fontconfig ];
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 7e1fed14bfe9..333d90f3fa09 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -16,7 +16,7 @@
 
   libxkbcommon,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
   wayland,
 }:
@@ -54,7 +54,7 @@ buildNpmPackage.override { inherit nodejs; } rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libxkbcommon
     libx11
-    libXtst
+    libxtst
     libxi
     wayland
   ];
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index c311424b2ca3..3f6e3e6e7d1a 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -11,7 +11,7 @@
   curl,
   darwinMinVersionHook,
   libxi,
-  libXtst,
+  libxtst,
   libargon2,
   libusb1,
   minizip,
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     botan3
     curl
     libxi
-    libXtst
+    libxtst
     libargon2
     libsForQt5.qtbase
     libsForQt5.qtsvg
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index 9f2ecc97c5cb..50229cc3c924 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -24,7 +24,7 @@
   libxext,
   libxrandr,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libxshmfence,
 }:
 let
@@ -60,7 +60,7 @@ let
     libxext
     libxrandr
     libxscrnsaver
-    libXtst
+    libxtst
     libxshmfence
     gnome-keyring
     libgbm
diff --git a/pkgs/by-name/ke/keym/package.nix b/pkgs/by-name/ke/keym/package.nix
index 604d6208e2c6..4e9c12b4b39f 100644
--- a/pkgs/by-name/ke/keym/package.nix
+++ b/pkgs/by-name/ke/keym/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     libxi
   ];
 
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index 04467f2abc20..568698e78b43 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   xorgproto,
-  libXtst,
+  libxtst,
   libxi,
   libxext,
   libxinerama,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     xorgproto
-    libXtst
+    libxtst
     libxi
     libxext
     libxinerama
diff --git a/pkgs/by-name/ke/keyspersecond/package.nix b/pkgs/by-name/ke/keyspersecond/package.nix
index 9d96246df6d2..ee44ad513137 100644
--- a/pkgs/by-name/ke/keyspersecond/package.nix
+++ b/pkgs/by-name/ke/keyspersecond/package.nix
@@ -9,7 +9,7 @@
   jre,
   libGL,
   libx11,
-  libXtst,
+  libxtst,
   libxkbcommon,
   libxcb,
   libXt,
@@ -24,7 +24,7 @@ let
     libGL
     # jnativehook dependencies
     libx11
-    libXtst
+    libxtst
     libxkbcommon
     libxcb
     libXt
diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index c18f75c5b24b..ebc51c125c9c 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -37,7 +37,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   pcre2,
   libdeflate,
 
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
     pcre2
   ];
 
diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
index b90917531b13..f7b000d1c12f 100644
--- a/pkgs/by-name/kn/knobkraft-orm/package.nix
+++ b/pkgs/by-name/kn/knobkraft-orm/package.nix
@@ -23,7 +23,7 @@
   libsepol,
   libthai,
   libdatrie,
-  xorg,
+  libxtst,
   libxdmcp,
   lerc,
   libxkbcommon,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     lerc
     libxkbcommon
     libepoxy
-    xorg.libXtst
+    libxtst
     sqlite
     git
     libdeflate
diff --git a/pkgs/by-name/ks/ksuperkey/package.nix b/pkgs/by-name/ks/ksuperkey/package.nix
index 67f10a48f21f..c54308d55364 100644
--- a/pkgs/by-name/ks/ksuperkey/package.nix
+++ b/pkgs/by-name/ks/ksuperkey/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXtst,
+  libxtst,
   pkg-config,
   xorgproto,
   libxi,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/la/lan-mouse/package.nix b/pkgs/by-name/la/lan-mouse/package.nix
index 2e830e935b2e..97acca9f355b 100644
--- a/pkgs/by-name/la/lan-mouse/package.nix
+++ b/pkgs/by-name/la/lan-mouse/package.nix
@@ -7,7 +7,7 @@
   gtk4,
   libadwaita,
   libx11,
-  libXtst,
+  libxtst,
   pkg-config,
   wrapGAppsHook4,
 }:
@@ -44,7 +44,7 @@ rustPlatform.buildRustPackage rec {
     gtk4
     libadwaita
     libx11
-    libXtst
+    libxtst
   ];
 
   cargoHash = "sha256-+UXRBYfbkb114mwDGj36oG5ZT3TQtcEzsbyZvtWTMxM=";
diff --git a/pkgs/by-name/li/libfakekey/package.nix b/pkgs/by-name/li/libfakekey/package.nix
index 75da08ddfd3c..5b1266147678 100644
--- a/pkgs/by-name/li/libfakekey/package.nix
+++ b/pkgs/by-name/li/libfakekey/package.nix
@@ -7,7 +7,7 @@
   libtool,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   pkg-config,
   xorgproto,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxi
-    libXtst
+    libxtst
     xorgproto
   ];
 
diff --git a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
index 5e89f53f019c..617a449bb480 100644
--- a/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
+++ b/pkgs/by-name/li/librewolf-bin-unwrapped/package.nix
@@ -9,7 +9,7 @@
   curl,
   dbus-glib,
   gtk3,
-  libXtst,
+  libxtst,
   libva,
   pciutils,
   pipewire,
@@ -65,7 +65,7 @@ stdenv.mkDerivation {
     adwaita-icon-theme
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   runtimeDependencies = [
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index ee67ea5f43d7..08f0c1ce1550 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxtst,
   libxi,
   libxinerama,
   libxext,
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     xorg.libXt
-    xorg.libXtst
+    libxtst
     libxext
     libxkbfile
   ];
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index de962dc9dfc6..7ca76a9b9a86 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -43,7 +43,7 @@ let
       libxcursor
       libxcomposite
       libxfixes
-      xorg.libXtst
+      libxtst
       libxscrnsaver
       libice
       xorg.libXt
diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
index b34a4fd05d0a..c7616d843cb4 100644
--- a/pkgs/by-name/ma/magpie/package.nix
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -22,7 +22,7 @@
   libxkbfile,
   libxdamage,
   libxkbcommon,
-  libXtst,
+  libxtst,
   libinput,
   libdrm,
   libgbm,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [
     # required for pkg-config to detect magpie-clutter
     json-glib
-    libXtst
+    libxtst
     libcap_ng
     graphene
     mesa-gl-headers
diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index 342c9a67f923..2164a10122fd 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -18,7 +18,7 @@
   nss,
   openssl,
   udev,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxdamage,
   libxshmfence,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbfile
     libxdamage
     libxscrnsaver
-    xorg.libXtst
+    libxtst
     libxshmfence
     libgbm
     libdrm
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 644bec4a82a4..a657dbf416ca 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libx11,
   libxext,
-  libXtst,
+  libxtst,
   libxrender,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libx11
     libxext
-    libXtst
+    libxtst
     libxrender
   ];
 
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index f39169379f0f..3c38de14a67f 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -45,7 +45,7 @@
   xcbutilimage,
   xcbutilkeysyms,
   xkeyboard_config,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -144,7 +144,7 @@ stdenv.mkDerivation {
     libxmu
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxcb
   ]
   ++ lib.optional cudaSupport cudaEnv;
diff --git a/pkgs/by-name/mc/mcpelauncher-client/package.nix b/pkgs/by-name/mc/mcpelauncher-client/package.nix
index 3d2ac4f777e2..41ca23a21ebb 100644
--- a/pkgs/by-name/mc/mcpelauncher-client/package.nix
+++ b/pkgs/by-name/mc/mcpelauncher-client/package.nix
@@ -9,7 +9,7 @@
   zlib,
   libpng,
   libglvnd,
-  xorg,
+  libxtst,
   libxi,
   libx11,
   libevdev,
@@ -72,7 +72,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libglvnd
     libx11
     libxi
-    xorg.libXtst
+    libxtst
     libevdev
     curl
     pulseaudio
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 22f5d283ebef..ca919eb574cd 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -38,7 +38,7 @@
   libxrender,
   libxscrnsaver,
   libxshmfence,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -135,7 +135,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/mi/microsoft-identity-broker/package.nix b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
index ac38570b14c7..55e854c1cb75 100644
--- a/pkgs/by-name/mi/microsoft-identity-broker/package.nix
+++ b/pkgs/by-name/mi/microsoft-identity-broker/package.nix
@@ -10,7 +10,7 @@
   nixosTests,
   bash,
   glib,
-  xorg,
+  libxtst,
   alsa-lib,
 }:
 stdenv.mkDerivation rec {
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     glib
-    xorg.libXtst
+    libxtst
     alsa-lib
   ];
 
diff --git a/pkgs/by-name/mi/mid2key/package.nix b/pkgs/by-name/mi/mid2key/package.nix
index 669d903f9ef0..6053aac5b77c 100644
--- a/pkgs/by-name/mi/mid2key/package.nix
+++ b/pkgs/by-name/mi/mid2key/package.nix
@@ -5,7 +5,7 @@
   alsa-lib,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   xorgproto,
 }:
 
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libx11
     libxi
-    libXtst
+    libxtst
     xorgproto
   ];
 
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 2f7e3ab1ed50..7ca4d4a16f33 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   runtimeShell,
   gtk3,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -112,7 +112,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxkbfile
     libxshmfence
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
index ed2e60f79afb..0c284d120cce 100644
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ b/pkgs/by-name/mo/mouse-actions-gui/package.nix
@@ -11,7 +11,7 @@
 
   pkg-config,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   libevdev,
   udevCheckHook,
   gtk3,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     # Base deps
-    libXtst
+    libxtst
     libevdev
 
     # Tauri deps
diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
index 9c506da79844..8bad10e3929a 100644
--- a/pkgs/by-name/mo/mouse-actions/package.nix
+++ b/pkgs/by-name/mo/mouse-actions/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxi,
-  libXtst,
+  libxtst,
   libevdev,
   udevCheckHook,
 }:
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     libx11
     libxi
-    libXtst
+    libxtst
     libevdev
   ];
 
diff --git a/pkgs/by-name/mo/mousetweaks/package.nix b/pkgs/by-name/mo/mousetweaks/package.nix
index 9e495cecf499..e5dc9f4f8c95 100644
--- a/pkgs/by-name/mo/mousetweaks/package.nix
+++ b/pkgs/by-name/mo/mousetweaks/package.nix
@@ -8,7 +8,7 @@
   gnome,
   gsettings-desktop-schemas,
   wrapGAppsHook3,
-  xorg,
+  libxtst,
   libxfixes,
   libxcursor,
   libx11,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     gtk3
     gsettings-desktop-schemas
     libx11
-    xorg.libXtst
+    libxtst
     libxfixes
     libxcursor
   ];
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index 326a3e3b333d..6a4216ebf1f9 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -24,7 +24,7 @@
   libxcvt,
   libxdamage,
   libxkbcommon,
-  libXtst,
+  libxtst,
   mesa-gl-headers,
   meson,
   ninja,
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
   propagatedBuildInputs = [
     # required for pkg-config to detect muffin-clutter
     json-glib
-    libXtst
+    libxtst
     graphene
     mesa-gl-headers
   ];
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index df0e6815cbcb..fddee4e73254 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -25,7 +25,7 @@
   libxext,
   libxrender,
   libXt,
-  libXtst,
+  libxtst,
   libgbm,
   pango,
   pciutils,
@@ -77,7 +77,7 @@ let
       libxext
       libxrender
       libXt
-      libXtst
+      libxtst
       libgbm
       pango
       pciutils
@@ -149,7 +149,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index ba766465bee3..af5b24143210 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -20,7 +20,7 @@
   libgbm,
   libGL,
   wayland,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -71,7 +71,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxcb
     libxshmfence
     nspr
diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
index ac5ef0b50b92..8428293895d8 100644
--- a/pkgs/by-name/mu/multivnc/package.nix
+++ b/pkgs/by-name/mu/multivnc/package.nix
@@ -17,7 +17,7 @@
   libsepol,
   libthai,
   libdatrie,
-  xorg,
+  libxtst,
   libxdmcp,
   lerc,
   libxkbcommon,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
     libxkbcommon
     libepoxy
     libxdmcp
-    xorg.libXtst
+    libxtst
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 07054a49f23d..b58d30934d9a 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -23,7 +23,7 @@
   libxext,
   libxfixes,
   libxi,
-  libXtst,
+  libxtst,
   libxkbfile,
   xkeyboard_config,
   libxkbcommon,
@@ -158,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxi
-    libXtst
+    libxtst
     libxkbfile
     xkeyboard_config
     libxkbcommon
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 918dfc3f4dd8..babc43777c02 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -3,7 +3,7 @@
   lib,
   stdenv,
   squashfsTools,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -98,7 +98,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    xorg.libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index c6b2cb57e45a..1f8edbdc6f90 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxtst,
   libxrandr,
   libxpm,
   libxinerama,
@@ -67,7 +68,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxpm
     libxrandr
-    xorg.libXtst
+    libxtst
     pixman
     xkbcomp
     xorg.xkeyboardconfig
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index fdc118944bb0..0c657bd69887 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -6,7 +6,7 @@
   libxext,
   libx11,
   libxrender,
-  libXtst,
+  libxtst,
   libxi,
   freetype,
   alsa-lib,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libx11
     libxrender
-    libXtst
+    libxtst
     libxi
     freetype
     alsa-lib
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index 2bba9e4ff63e..4ed8fe92d48d 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -112,7 +112,7 @@ let
           libxrandr
           libxrender
           libxscrnsaver
-          xorg.libXtst
+          libxtst
           zlib
           libxml2_13
 
diff --git a/pkgs/by-name/on/onboard/package.nix b/pkgs/by-name/on/onboard/package.nix
index 60bee95ae1bc..1e6c9fbc3d36 100644
--- a/pkgs/by-name/on/onboard/package.nix
+++ b/pkgs/by-name/on/onboard/package.nix
@@ -26,7 +26,7 @@
   procps,
   python3,
   wrapGAppsHook3,
-  xorg,
+  libxtst,
   libxkbfile,
   yelp,
 }:
@@ -93,7 +93,7 @@ python3.pkgs.buildPythonApplication rec {
     libxkbcommon
     mousetweaks
     udev
-    xorg.libXtst
+    libxtst
     libxkbfile
   ]
   ++ lib.optional atspiSupport at-spi2-core;
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index f7675d4c14b2..482374cbdd0d 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -35,7 +35,7 @@
   qt5,
   wrapGAppsHook3,
   xkeyboard_config,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -128,7 +128,7 @@ let
       libxrandr
       libxrender
       libxscrnsaver
-      xorg.libXtst
+      libxtst
     ];
 
     dontWrapQtApps = true;
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 8c564f785672..8d0823306974 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -22,7 +22,7 @@
   libxi,
   libxrender,
   libxrandr,
-  libXtst,
+  libxtst,
   libxcrypt,
   libxml2,
   pkg-config,
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxrender
     libxrandr
-    libXtst
+    libxtst
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index d8521cfc1268..eb30117219fe 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -15,7 +15,7 @@
 
   gtk2,
   gtk3,
-  libXtst,
+  libxtst,
   libXxf86vm,
   glib,
   alsa-lib,
@@ -107,7 +107,7 @@ stdenv.mkDerivation {
   buildInputs = [
     gtk2
     gtk3
-    libXtst
+    libxtst
     libXxf86vm
     glib
     alsa-lib
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 11d094fc6d88..0c198934c8f6 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -23,7 +23,7 @@
   nspr,
   nss,
   pango,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -69,7 +69,7 @@ let
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     (lib.getLib stdenv.cc.cc)
     stdenv.cc.cc
   ];
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 681d245b091a..d7900f55fdee 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -27,7 +27,7 @@
   brotli,
   libxkbcommon,
   libxcb,
-  xorg,
+  libxtst,
   libxrandr,
   libxfixes,
   libxext,
@@ -161,7 +161,7 @@ let
         libx11
         libxdamage
         xrandr
-        xorg.libXtst
+        libxtst
         libxcomposite
         libxext
         libxfixes
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 0180603e6142..66a26c9534bc 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -29,7 +29,7 @@
   vulkan-loader,
   wrapGAppsHook3,
   xdg-utils,
-  xorg,
+  libxtst,
   libxrandr,
   libxfixes,
   libxext,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxrandr
-    xorg.libXtst
+    libxtst
   ];
 
   dontUnpack = true;
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 59a60dae4fc7..7a2d4a5517c9 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxinerama,
@@ -77,7 +78,7 @@ let
       libxinerama
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       libxshmfence
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index f7192e05ab29..d2a229055a36 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxinerama,
@@ -77,7 +78,7 @@ let
       libxinerama
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       libxshmfence
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index a618605f26a9..f350b62a804a 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -12,7 +12,7 @@
   webkitgtk_4_1,
   zenity,
   curl,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxinerama,
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
     libxrender
     libxrandr
     libxdmcp
-    xorg.libXtst
+    libxtst
     xvfb
     libsysprof-capture
     pcre2
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index c899fd92e6d9..368b21b753d5 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   ladspaH,
 }:
 
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     ladspaH
   ];
 
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index e6e8147cab87..027e03d335e7 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -24,7 +24,7 @@
   libxext,
   libxfixes,
   libxrender,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   nss,
   nspr,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxrender
-    libXtst
+    libxtst
     libxscrnsaver
     nss
     nspr
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index d9c7a3cf3e37..b1e62094171f 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -28,7 +28,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libnghttp2,
   libudev0-shim,
   libxcb,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libxcb
     nspr
     nss
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 54d1c0d17760..4e1fae54e7f6 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -27,7 +27,7 @@
   libxrandr,
   libxrender,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libdrm,
   libgbm,
   libGL,
@@ -136,7 +136,7 @@ stdenv.mkDerivation {
           libxrender
           libxscrnsaver
           libxkbcommon
-          libXtst
+          libxtst
           nspr
           nss
           pango
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 84f22ae9aa68..5f4bff2fcb04 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -34,7 +34,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   libgbm,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -111,7 +111,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     nspr
     nss
     libxcb
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 09566de8ac25..6f92d963e21d 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libxi,
   libXt,
-  libXtst,
+  libxtst,
   xercesc,
   qrencode,
   libuuid,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxext
     libxi
     libXt
-    libXtst
+    libxtst
     libuuid
     libyubikey
     yubikey-personalization
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index d4a1ef75c72d..75015abd6d89 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   writableTmpDirAsHomeHook,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index dbf8c6b60167..a87050b702cd 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -27,7 +27,7 @@
   pango,
   pciutils,
   udev,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxrender
     libxscrnsaver
-    xorg.libXtst
+    libxtst
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 62ddcff6e353..85bfe90885e4 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -61,7 +61,7 @@ buildFHSEnv rec {
       expat
       dbus
       # qsys requirements
-      xorg.libXtst
+      libxtst
       libxi
       dejavu_fonts
       gnumake
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index c8844b4d7da0..cdd58157cd3a 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -11,7 +11,7 @@
   libxpm,
   libxrandr,
   libXt,
-  libXtst,
+  libxtst,
   perl,
   pkg-config,
   readline,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxpm
     libxrandr
     libXt
-    libXtst
+    libxtst
     perl
     readline
     xorgproto
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index a195a9773421..b6062f32d77f 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   unzip,
   cairo,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -65,7 +65,7 @@ let
 
     libx11
     libxcursor
-    xorg.libXtst
+    libxtst
     libxcb
     libxext
     libxi
diff --git a/pkgs/by-name/re/recaf-launcher/package.nix b/pkgs/by-name/re/recaf-launcher/package.nix
index 6922755fce78..94e6edfa275c 100644
--- a/pkgs/by-name/re/recaf-launcher/package.nix
+++ b/pkgs/by-name/re/recaf-launcher/package.nix
@@ -27,7 +27,7 @@ buildFHSEnv {
       glib
       gtk3
       pango
-      xorg.libXtst
+      libxtst
       libx11
       xorg_sys_opengl
     ];
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 7512b57f8d7b..f5121c582b85 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -5,7 +5,7 @@
   libxi,
   libxrandr,
   libXt,
-  libXtst,
+  libxtst,
 }:
 
 buildGoModule rec {
@@ -23,7 +23,7 @@ buildGoModule rec {
     libxi
     libxrandr
     libXt
-    libXtst
+    libxtst
   ];
   tags = [ "portal,x11" ];
 
diff --git a/pkgs/by-name/re/renoise/package.nix b/pkgs/by-name/re/renoise/package.nix
index bc083dab3e34..7121f1e8d676 100644
--- a/pkgs/by-name/re/renoise/package.nix
+++ b/pkgs/by-name/re/renoise/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   mpg123,
   pipewire,
   releasePath ? null,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     pipewire
   ];
 
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 23c856d8d2f2..775f412f3206 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -22,7 +22,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libdrm,
   libpulseaudio,
   libxcb,
@@ -67,7 +67,7 @@ let
     libxscrnsaver
     libxcursor
     libxrender
-    libXtst
+    libxtst
     libpulseaudio
     udev
   ];
diff --git a/pkgs/by-name/ro/roxterm/package.nix b/pkgs/by-name/ro/roxterm/package.nix
index 91b4a14716db..da20b9958e2f 100644
--- a/pkgs/by-name/ro/roxterm/package.nix
+++ b/pkgs/by-name/ro/roxterm/package.nix
@@ -10,7 +10,7 @@
   harfbuzz,
   lib,
   libxdmcp,
-  libXtst,
+  libxtst,
   libepoxy,
   libpthread-stubs,
   libselinux,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     harfbuzz
     libxdmcp
-    libXtst
+    libxtst
     libepoxy
     libpthread-stubs
     libselinux
diff --git a/pkgs/by-name/ru/rustdesk-flutter/package.nix b/pkgs/by-name/ru/rustdesk-flutter/package.nix
index df6437fe863f..957004a4ce7a 100644
--- a/pkgs/by-name/ru/rustdesk-flutter/package.nix
+++ b/pkgs/by-name/ru/rustdesk-flutter/package.nix
@@ -8,7 +8,7 @@
   ffmpeg_7,
   gst_all_1,
   fuse3,
-  libXtst,
+  libxtst,
   libaom,
   libopus,
   libpulseaudio,
@@ -127,7 +127,7 @@ flutter329.buildFlutterApplication rec {
     fuse3
     gst_all_1.gst-plugins-base
     gst_all_1.gstreamer
-    libXtst
+    libxtst
     libaom
     libopus
     libpulseaudio
diff --git a/pkgs/by-name/ru/rustdesk/package.nix b/pkgs/by-name/ru/rustdesk/package.nix
index e523a6cfa9ed..040606c31e4d 100644
--- a/pkgs/by-name/ru/rustdesk/package.nix
+++ b/pkgs/by-name/ru/rustdesk/package.nix
@@ -16,7 +16,7 @@
   libgit2,
   libpulseaudio,
   libsodium,
-  libXtst,
+  libxtst,
   libvpx,
   libyuv,
   libopus,
@@ -93,7 +93,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
     libpulseaudio
     libsodium
-    libXtst
+    libxtst
     libvpx
     libyuv
     libopus
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 245fac231030..10c7015c432d 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -50,7 +50,7 @@ appimageTools.wrapType2 {
       libxfixes
       libxi
       libxrender
-      xorg.libXtst
+      libxtst
       nss
       nspr
       dbus
diff --git a/pkgs/by-name/sa/sawfish/package.nix b/pkgs/by-name/sa/sawfish/package.nix
index 968dbd1a934f..677a28140ec8 100644
--- a/pkgs/by-name/sa/sawfish/package.nix
+++ b/pkgs/by-name/sa/sawfish/package.nix
@@ -11,7 +11,7 @@
   libxcrypt,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   librep,
   makeWrapper,
   pango,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcrypt
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     librep
     pango
     rep-gtk
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index c181e5189820..8487f300a755 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -102,7 +103,7 @@ let
       libxi
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       xorg.libXxf86vm
     ];
 
diff --git a/pkgs/by-name/sc/screenkey/package.nix b/pkgs/by-name/sc/screenkey/package.nix
index 2b8f73838f43..9a909ebf2c92 100644
--- a/pkgs/by-name/sc/screenkey/package.nix
+++ b/pkgs/by-name/sc/screenkey/package.nix
@@ -2,7 +2,7 @@
   lib,
   fetchFromGitLab,
   wrapGAppsHook3,
-  xorg,
+  libxtst,
   libx11,
   gobject-introspection,
   gtk3,
@@ -62,7 +62,7 @@ python3.pkgs.buildPythonApplication rec {
   postPatch = ''
     substituteInPlace Screenkey/xlib.py \
       --replace-fail libX11.so.6 ${lib.getLib libx11}/lib/libX11.so.6 \
-      --replace-fail libXtst.so.6 ${lib.getLib xorg.libXtst}/lib/libXtst.so.6
+      --replace-fail libXtst.so.6 ${lib.getLib libxtst}/lib/libXtst.so.6
   '';
 
   meta = {
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index e45f30c512ed..52b2402ec4a0 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -14,7 +14,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxrandr
-    libXtst
+    libxtst
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index f519be489f31..04c66b11d87d 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -33,7 +33,7 @@
   libxext,
   libxfixes,
   libxrender,
-  libXtst,
+  libxtst,
   libxscrnsaver,
   nss,
   nspr,
@@ -178,7 +178,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libappindicator-gtk3
     libpulseaudio
     libnotify
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index c9dd0e775139..dcd57b9145c3 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -40,7 +40,7 @@
   systemd,
   wayland,
   xdg-utils,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
       libxi
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       libxkbfile
       libxshmfence
     ]
diff --git a/pkgs/by-name/sm/smartgit/package.nix b/pkgs/by-name/sm/smartgit/package.nix
index 85c153ae6c17..3de1113f331e 100644
--- a/pkgs/by-name/sm/smartgit/package.nix
+++ b/pkgs/by-name/sm/smartgit/package.nix
@@ -8,7 +8,7 @@
   glib,
   adwaita-icon-theme,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   which,
 }:
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           gtk3
           glib
-          libXtst
+          libxtst
         ]
       } \
       --prefix SMARTGIT_JAVA_HOME : ${jre} \
diff --git a/pkgs/by-name/sm/smartsynchronize/package.nix b/pkgs/by-name/sm/smartsynchronize/package.nix
index 0b6fa30fc3a5..e0042ada9cbd 100644
--- a/pkgs/by-name/sm/smartsynchronize/package.nix
+++ b/pkgs/by-name/sm/smartsynchronize/package.nix
@@ -8,7 +8,7 @@
   glib,
   adwaita-icon-theme,
   wrapGAppsHook3,
-  libXtst,
+  libxtst,
   which,
 }:
 let
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           gtk3
           glib
-          libXtst
+          libxtst
         ]
       } \
       --prefix JAVA_HOME : ${jre} \
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index a5b1d1bcc58a..261f486f0727 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -29,7 +29,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxcb,
   libxshmfence,
   pango,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libx11
     libxscrnsaver
-    libXtst
+    libxtst
     libxcb
     libxshmfence
     libgbm
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     nspr
     nss
     libxcb
diff --git a/pkgs/by-name/sn/snippetpixie/package.nix b/pkgs/by-name/sn/snippetpixie/package.nix
index 68ed6474a69c..e4bbde3ba65f 100644
--- a/pkgs/by-name/sn/snippetpixie/package.nix
+++ b/pkgs/by-name/sn/snippetpixie/package.nix
@@ -21,7 +21,7 @@
   ibus,
   json-glib,
   pantheon,
-  xorg,
+  libxtst,
 }:
 
 stdenv.mkDerivation rec {
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     dbus
     ibus
     json-glib
-    xorg.libXtst
+    libxtst
     pantheon.granite
   ];
 
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 4d606ac50cea..d1dc637e8bce 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index 9159a47accd1..fceafca9bc73 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 70322f83eaf6..bc9a6d7dcdaf 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -7,7 +7,7 @@
   alsa-lib,
   copyDesktopItems,
   makeDesktopItem,
-  xorg,
+  libxtst,
   libxrandr,
   libxinerama,
   libxdmcp,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
     libxcursor
     libxinerama
     libxrandr
-    xorg.libXtst
+    libxtst
     libxdmcp
     xvfb
     libGL
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index d958ee7328ec..7bfd53db2df8 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -79,7 +79,7 @@ stdenv.mkDerivation {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index b598c2fcf109..281d042e59b3 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXtst,
+  libxtst,
   libxdmcp,
   libxext,
   xvfb,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxinerama
     libxrandr
-    libXtst
+    libxtst
     libxdmcp
     libxext
     xvfb
diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index a472e6059634..b42755b4347b 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -26,7 +26,7 @@
   pangomm,
   pcre,
   util-linuxMinimal, # provides libmount
-  xorg,
+  libxtst,
   libxdmcp,
   libpthread-stubs,
   zlib,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     util-linuxMinimal
     libpthread-stubs
     libxdmcp
-    xorg.libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index c1123ace9a69..4cd35891eed7 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -3,7 +3,7 @@
   lib,
   stdenv,
   squashfsTools,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -107,7 +107,7 @@ let
     libxrender
     libxscrnsaver
     libxshmfence
-    xorg.libXtst
+    libxtst
     zlib
   ];
 in
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index a2d8e76c81f2..797248ff35af 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -8,7 +8,7 @@
   gtk3,
   glib,
   systemd,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxfixes
           libxi
           libxrender
-          xorg.libXtst
+          libxtst
           libxshmfence
           libxkbcommon
           nss
diff --git a/pkgs/by-name/st/stepmania/package.nix b/pkgs/by-name/st/stepmania/package.nix
index a447ebb62b07..096d4dbb807c 100644
--- a/pkgs/by-name/st/stepmania/package.nix
+++ b/pkgs/by-name/st/stepmania/package.nix
@@ -16,7 +16,7 @@
   libpulseaudio,
   libvorbis,
   udev,
-  xorg,
+  libxtst,
   zlib,
 }:
 
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     libpulseaudio
     libvorbis
     udev
-    xorg.libXtst
+    libxtst
     zlib
   ];
 
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index c35d8fa08102..732652569acb 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -11,7 +11,7 @@
   avahi,
   libevdev,
   libpulseaudio,
-  xorg,
+  libxtst,
   libxrandr,
   libxi,
   libxfixes,
@@ -139,7 +139,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libxcb
     libxfixes
     libxrandr
-    xorg.libXtst
+    libxtst
     libxi
     openssl
     libopus
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 9aad04b1c49d..1cfee22d3f74 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxi,
   libxinerama,
-  libXtst,
+  libxtst,
   layout ? "mobile-intl",
   conf ? null,
   patches ? [ ],
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxinerama
-    libXtst
+    libxtst
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 4047e9611947..2ac9b0ef8498 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libxkbfile,
   libxi,
-  libXtst,
+  libxtst,
   libxrandr,
   libxinerama,
   xkeyboardconfig,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
     libsm
     libx11
     libxi
-    libXtst
+    libxtst
     libxrandr
     libxinerama
     libxkbfile
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 215a2aeb5e09..62f2db8b663e 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -26,7 +26,7 @@
   pipewire,
   udev,
   libGL,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxfixes,
   libxdamage,
@@ -69,7 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libxdamage
     libxfixes
     libxshmfence
-    xorg.libXtst
+    libxtst
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 7de6a801598e..e0ed4c20df05 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -40,7 +40,7 @@
   dbus,
   libepoxy,
   libxdmcp,
-  libXtst,
+  libxtst,
   libpthread-stubs,
   libselinux,
   libsepol,
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus
     libepoxy
     libxdmcp
-    libXtst
+    libxtst
     libpthread-stubs
     libxkbcommon
     libselinux
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index 477bb59f8167..ee7b6897f1b9 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -9,7 +9,7 @@
   libevent,
   libvpx,
   libxslt,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxdamage,
   minizip,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libxslt
     libxscrnsaver
     libxdamage
-    xorg.libXtst
+    libxtst
     minizip
     nss
     re2
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index abe2284f4cf4..696d70a1734d 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxtst,
   libxrandr,
   libxi,
   libxft,
@@ -153,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       perl
       xorgproto
       xorg.utilmacros
-      xorg.libXtst
+      libxtst
       libxext
       libx11
       libxext
diff --git a/pkgs/by-name/tl/tlaplus-toolbox/package.nix b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
index 35fe2d8ab99d..91c37dbb1f8a 100644
--- a/pkgs/by-name/tl/tlaplus-toolbox/package.nix
+++ b/pkgs/by-name/tl/tlaplus-toolbox/package.nix
@@ -5,7 +5,7 @@
   makeDesktopItem,
   stdenv,
   gtk3,
-  libXtst,
+  libxtst,
   glib,
   zlib,
   wrapGAppsHook3,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           gtk3
-          libXtst
+          libxtst
           glib
           zlib
         ]
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 8a880c98440a..f626c0a36c4b 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -25,7 +25,7 @@
   libxcomposite,
   libxdamage,
   libxfixes,
-  libXtst,
+  libxtst,
   nss,
   libXxf86vm,
   gtk3,
@@ -95,7 +95,7 @@ buildFHSEnv {
     libxcomposite
     libxdamage
     libxfixes
-    libXtst
+    libxtst
     nss
     libXxf86vm
     gtk3
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 6102c10b11f0..6df6696d94d2 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -25,7 +25,7 @@
   libxext,
   libxrender,
   libXt,
-  libXtst,
+  libxtst,
   libgbm,
   pango,
   pciutils,
@@ -82,7 +82,7 @@ let
       libxext
       libxrender
       libXt
-      libXtst
+      libxtst
       libgbm
       pango
       pciutils
@@ -162,7 +162,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     dbus-glib
-    libXtst
+    libxtst
   ];
 
   # Firefox uses "relrhack" to manually process relocations from a fixed offset
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index 22adefc47dac..ca98e4c126bc 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -8,7 +8,7 @@
   libinput,
   pugixml,
   cairo,
-  xorg,
+  libxtst,
   libxrandr,
   libxi,
   libxdmcp,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     gtk3-x11
     libx11
-    xorg.libXtst
+    libxtst
     libxrandr
     libxi
     libxdmcp
diff --git a/pkgs/by-name/tr/transcribe/package.nix b/pkgs/by-name/tr/transcribe/package.nix
index 63862e162d23..738549368427 100644
--- a/pkgs/by-name/tr/transcribe/package.nix
+++ b/pkgs/by-name/tr/transcribe/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   libsm,
   libx11,
-  libXtst,
+  libxtst,
   libpng12,
   pango,
   zlib,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
       gdk-pixbuf
       alsa-lib
       libx11
-      libXtst
+      libxtst
       libsm
       libpng12
       gstreamer
diff --git a/pkgs/by-name/ud/udig/package.nix b/pkgs/by-name/ud/udig/package.nix
index 11986834ee11..08ed305dd5fe 100644
--- a/pkgs/by-name/ud/udig/package.nix
+++ b/pkgs/by-name/ud/udig/package.nix
@@ -5,7 +5,7 @@
   unzip,
   makeWrapper,
   jre8,
-  libXtst,
+  libxtst,
   gdal,
 }:
 let
@@ -58,7 +58,7 @@ let
         --prefix PATH : ${jre8}/bin \
         --prefix LD_LIBRARY_PATH : ${
           lib.makeLibraryPath [
-            libXtst
+            libxtst
             gdal
           ]
         }
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index c073535e82f9..1836ab96b8af 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
         libxcb
         libxshmfence
         libxscrnsaver
-        xorg.libXtst
+        libxtst
 
         # Unity Hub additional dependencies
         libva
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 83e61959e757..1c2611612547 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -34,7 +34,7 @@
   libxrandr,
   libxrender,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   libgbm,
   nspr,
   nss,
@@ -91,7 +91,7 @@ stdenv.mkDerivation rec {
     libxrandr
     libxrender
     libxscrnsaver
-    libXtst
+    libxtst
     libgbm
     nspr
     nss
diff --git a/pkgs/by-name/ur/urserver/package.nix b/pkgs/by-name/ur/urserver/package.nix
index 1fe3913ac60a..0fbeb6c3b387 100644
--- a/pkgs/by-name/ur/urserver/package.nix
+++ b/pkgs/by-name/ur/urserver/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   bluez,
   libx11,
-  libXtst,
+  libxtst,
   makeWrapper,
   versionCheckHook,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation (
       wrapProgram $out/bin/urserver --prefix LD_LIBRARY_PATH : "${
         lib.makeLibraryPath [
           libx11
-          libXtst
+          libxtst
           bluez
         ]
       }"
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 410d2f4c8747..0f3394989627 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -14,7 +14,7 @@
   libxi,
   libxrandr,
   libXxf86vm,
-  libXtst,
+  libxtst,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -28,7 +28,7 @@ let
     libxi
     libxrandr
     libXxf86vm
-    libXtst
+    libxtst
     fontconfig
   ];
   jdkWithFX = jdk.override { enableJavaFX = true; };
diff --git a/pkgs/by-name/ve/vesta-viewer/package.nix b/pkgs/by-name/ve/vesta-viewer/package.nix
index a4cb6af59f16..0abd32a5a28c 100644
--- a/pkgs/by-name/ve/vesta-viewer/package.nix
+++ b/pkgs/by-name/ve/vesta-viewer/package.nix
@@ -15,6 +15,7 @@
   gtk3,
   gtk2,
   xorg,
+  libxtst,
   temurin-jre-bin,
 }:
 
@@ -49,7 +50,7 @@ let
       gtk2
       temurin-jre-bin
       xorg.libXxf86vm
-      xorg.libXtst
+      libxtst
     ];
 
     src = fetchzip {
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 8858b5edbb75..5e5c8b07198d 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -158,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxrender
     libxscrnsaver
-    xorg.libXtst
+    libxtst
     libxcb
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 0772c1d5951c..259907f6ac5e 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -17,7 +17,7 @@
   libxscrnsaver,
   libxcomposite,
   libxdamage,
-  libXtst,
+  libxtst,
   libxrandr,
   alsa-lib,
   dbus,
@@ -119,7 +119,7 @@ stdenv.mkDerivation rec {
     libxscrnsaver
     libxcomposite
     libxdamage
-    libXtst
+    libxtst
     libxrandr
     atk
     at-spi2-atk
diff --git a/pkgs/by-name/vk/vk-messenger/package.nix b/pkgs/by-name/vk/vk-messenger/package.nix
index 0f68799e0ee7..7dfd160d7656 100644
--- a/pkgs/by-name/vk/vk-messenger/package.nix
+++ b/pkgs/by-name/vk/vk-messenger/package.nix
@@ -5,7 +5,7 @@
   rpmextract,
   undmg,
   autoPatchelfHook,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxdamage,
   libxkbfile,
@@ -66,7 +66,7 @@ let
     ];
     buildInputs = [
       libxdamage
-      xorg.libXtst
+      libxtst
       libxscrnsaver
       libxkbfile
       gtk3
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 7891498480f8..d4dab6885e6b 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -19,7 +19,7 @@
   libxcrypt-legacy,
   libGL,
   numactl,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -134,7 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxrender
     libxscrnsaver
-    xorg.libXtst
+    libxtst
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 29999e07545d..22f04f09de2d 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -12,7 +12,7 @@
   libxinerama,
   libxft,
   libxfixes,
-  libXtst,
+  libxtst,
   libx11,
   libxext,
 }:
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
       libxinerama
       libxft
       libxfixes
-      libXtst
+      libxtst
       libx11
       libxext
     ];
diff --git a/pkgs/by-name/wa/wasistlos/package.nix b/pkgs/by-name/wa/wasistlos/package.nix
index bb6a78e6a06a..f8ad1c8468b8 100644
--- a/pkgs/by-name/wa/wasistlos/package.nix
+++ b/pkgs/by-name/wa/wasistlos/package.nix
@@ -23,7 +23,7 @@
   pkg-config,
   webkitgtk_4_1,
   wrapGAppsHook3,
-  xorg,
+  libxtst,
   libxdmcp,
 }:
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     webkitgtk_4_1
     libxdmcp
-    xorg.libXtst
+    libxtst
   ];
 
   meta = {
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index b61ca1138f4b..e2c560b21682 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -42,7 +42,7 @@
   libxi,
   libxrandr,
   libxrender,
-  libXtst,
+  libxtst,
   libxshmfence,
   xcbutil,
   xcbutilimage,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    libXtst
+    libxtst
     libxshmfence
     xcbutil
     xcbutilimage
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 53637c912200..26baa1587e4e 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -102,7 +103,7 @@ let
     libxscrnsaver
     libxcomposite
     libxdamage
-    xorg.libXtst
+    libxtst
     libxrandr
     libnotify
     atk
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 188a378ffe11..a7be0cc5fe42 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -6,7 +6,7 @@
   autoPatchelfHook,
   makeWrapper,
   nss,
-  xorg,
+  libxtst,
   libxrandr,
   libxext,
   libxdamage,
@@ -204,7 +204,7 @@ stdenv.mkDerivation {
     libx11
     libsm
     libice
-    xorg.libXtst
+    libxtst
     desktop-file-utils
     libpulseaudio
     libgcrypt
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index e964f66c9f1f..94600be56e7f 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -57,7 +58,7 @@ rustPlatform.buildRustPackage {
     libxcursor
     libxrender
     libxfixes
-    xorg.libXtst
+    libxtst
     libxrandr
     libxcomposite
     libxi
diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
index 2875e73ee44e..400d846e8ad3 100644
--- a/pkgs/by-name/wi/windterm/package.nix
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -11,6 +11,7 @@
   alsa-lib,
   pulseaudio,
   xorg,
+  libxtst,
   libxcb,
   gtk3,
   atk,
@@ -43,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxcb
     xorg.xcbutil
-    xorg.libXtst
+    libxtst
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
     xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/wo/workrave/package.nix b/pkgs/by-name/wo/workrave/package.nix
index 394c59c5b9ce..730c297d0f04 100644
--- a/pkgs/by-name/wo/workrave/package.nix
+++ b/pkgs/by-name/wo/workrave/package.nix
@@ -13,7 +13,7 @@
   libice,
   libsm,
   libxscrnsaver,
-  libXtst,
+  libxtst,
   gobject-introspection,
   glib,
   glibmm,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libxscrnsaver
-    libXtst
+    libxtst
     glib
     glibmm
     gtkmm3
diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index 018968159e7f..a89d1c079219 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -13,7 +13,7 @@
   buildGoModule,
   pkg-config,
   autoPatchelfHook,
-  xorg,
+  libxtst,
   libx11,
   libxkbcommon,
   libayatana-appindicator,
@@ -172,7 +172,7 @@ buildGoModule {
 
   buildInputs = [
     libx11
-    xorg.libXtst
+    libxtst
     libxkbcommon
     libayatana-appindicator
     gtk3
diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index c7445ca9b768..0a54ebe3c8c2 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -23,6 +23,7 @@
   libmysqlclient,
   libsForQt5,
   xorg,
+  libxtst,
   libxdamage,
   # wpsoffice runtime dependencies
   cups,
@@ -147,7 +148,7 @@ else
       unixODBC
       libsForQt5.qtbase
       libxdamage
-      xorg.libXtst
+      libxtst
       xorg.libXv
     ];
 
diff --git a/pkgs/by-name/wp/wpsoffice/package.nix b/pkgs/by-name/wp/wpsoffice/package.nix
index 9a42f5efbc73..eaf03c5bbf67 100644
--- a/pkgs/by-name/wp/wpsoffice/package.nix
+++ b/pkgs/by-name/wp/wpsoffice/package.nix
@@ -13,6 +13,7 @@
   udev,
   gtk3,
   xorg,
+  libxtst,
   libxdamage,
   cups,
   pango,
@@ -76,7 +77,7 @@ stdenv.mkDerivation rec {
     gtk3
     libsForQt5.qt5.qtbase
     libxdamage
-    xorg.libXtst
+    libxtst
     xorg.libXv
   ];
 
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index f1d972666758..481c85dc2e4a 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   pkg-config,
   xorgproto,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     xorgproto
   ]
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 6668310274a9..e0d38335bc75 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libnotify,
   libpng,
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 0845f39d3e09..df831e408165 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libnotify,
   libpng,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libnotify # wxNotificationMessage backend
     libsecret # wxSecretStore backend
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 80e411f72ec5..c46c337048b2 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -5,7 +5,7 @@
   openssl,
   zlib,
   libjpeg,
-  xorg,
+  libxtst,
   libxrender,
   libxrandr,
   libxi,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libx11
     libjpeg
-    xorg.libXtst
+    libxtst
     libxinerama
     libxrandr
     libxext
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index ef1106953510..51466f358818 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   libx11,
-  libXtst,
+  libxtst,
   libxext,
   fetchFromGitHub,
   autoreconfHook,
@@ -27,7 +27,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     libxext
     libxi
   ];
diff --git a/pkgs/by-name/xa/xautoclick/package.nix b/pkgs/by-name/xa/xautoclick/package.nix
index 7462d85f1499..e1d90009050c 100644
--- a/pkgs/by-name/xa/xautoclick/package.nix
+++ b/pkgs/by-name/xa/xautoclick/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  xorg,
+  libxtst,
   pkg-config,
   cmake,
   libevdev,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libevdev
-    xorg.libXtst
+    libxtst
   ]
   ++ lib.optionals gtkSupport [
     gtk3
diff --git a/pkgs/by-name/xa/xautomation/package.nix b/pkgs/by-name/xa/xautomation/package.nix
index a0a7d7869284..c0669b8a0c94 100644
--- a/pkgs/by-name/xa/xautomation/package.nix
+++ b/pkgs/by-name/xa/xautomation/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxext,
   libxi,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXtst
+    libxtst
   ];
 
   meta = {
diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index c7262f88b4b6..b13d3d4e7779 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
 }:
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/xc/xclicker/package.nix b/pkgs/by-name/xc/xclicker/package.nix
index 2a1e05350083..85281bd0d8c9 100644
--- a/pkgs/by-name/xc/xclicker/package.nix
+++ b/pkgs/by-name/xc/xclicker/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   wrapGAppsHook3,
   gtk3,
-  libXtst,
+  libxtst,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gtk3
-    libXtst
+    libxtst
   ];
 
   mesonBuildType = "release";
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index fe202ecfc5fd..e861199ba952 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   perl,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
   libxinerama,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
     libxinerama
diff --git a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
index fb495803d2cb..e00f688648c7 100644
--- a/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-clipman-plugin/package.nix
@@ -11,7 +11,7 @@
   glib,
   gtk3,
   libx11,
-  libXtst,
+  libxtst,
   libxfce4ui,
   libxfce4util,
   qrencode,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXtst
+    libxtst
     libxfce4ui
     libxfce4util
     qrencode
diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index 8a4cf832b49a..c6165a7fc7d5 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxext,
   libxfixes,
-  libXtst,
+  libxtst,
   libxfce4ui,
   libxfce4util,
   wayland,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxfixes
-    libXtst
+    libxtst
     libxfce4ui
     libxfce4util
     wayland
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index f47901b93d75..5071a36e4c38 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -7,7 +7,7 @@
   libxft,
   libxi,
   libxinerama,
-  libXtst,
+  libxtst,
   libXv,
   libXxf86vm,
   libjpeg,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
     libxi
     libxinerama
-    libXtst
+    libxtst
     libXv
     libXxf86vm
     libjpeg
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 6a2bfa3c2af7..d30c265223d2 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -9,7 +9,7 @@
   xinput,
   libxi,
   libxext,
-  libXtst,
+  libxtst,
   libxpm,
   libx11,
   autoreconfHook,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libxrender
     libxft
     libxext
-    libXtst
+    libxtst
     libxpm
     libx11
     libxi
diff --git a/pkgs/by-name/xm/xmacro/package.nix b/pkgs/by-name/xm/xmacro/package.nix
index 638972c7dc99..f6876b87a7d3 100644
--- a/pkgs/by-name/xm/xmacro/package.nix
+++ b/pkgs/by-name/xm/xmacro/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXtst,
+  libxtst,
   xorgproto,
   libxi,
 }:
@@ -21,7 +21,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     xorgproto
     libxi
   ];
diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index 57f4c2fec9e8..eeac3bdaf13c 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxext,
   libxi,
-  libXtst,
+  libxtst,
   texinfo,
   xorgproto,
 }:
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxi
-    libXtst
+    libxtst
     texinfo
     xorgproto
   ];
diff --git a/pkgs/by-name/xn/xneur/package.nix b/pkgs/by-name/xn/xneur/package.nix
index 77bea02bb484..4cbda825a2b9 100644
--- a/pkgs/by-name/xn/xneur/package.nix
+++ b/pkgs/by-name/xn/xneur/package.nix
@@ -13,7 +13,7 @@
   gst_all_1,
   libnotify,
   pcre,
-  xorg,
+  libxtst,
   libxi,
   libxext,
   libx11,
@@ -48,7 +48,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libxi
-    xorg.libXtst
+    libxtst
     xosd
   ];
 
diff --git a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
index 8abdc0fc3b89..bb745306080a 100644
--- a/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
+++ b/pkgs/by-name/xp/xp-pen-g430-driver/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   libusb1,
   libx11,
-  libXtst,
+  libxtst,
   qt5,
   libglvnd,
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libusb1
     libx11
-    libXtst
+    libxtst
     qt5.qtbase
     libglvnd
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index b592810c2ad0..6c4e59c6b058 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -20,7 +20,7 @@
   libxcursor,
   libxi,
   libxrender,
-  libXtst,
+  libxtst,
   libXxf86vm,
   util-linux,
   socat,
@@ -80,7 +80,7 @@ stdenvNoCC.mkDerivation rec {
     libxcursor
     libxi
     libxrender
-    libXtst
+    libxtst
     libXxf86vm
     util-linux
     socat
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index a043f9e2f9ed..b07532736f60 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxtst,
   libxres,
   libxrender,
   libxrandr,
@@ -147,7 +148,7 @@ effectiveBuildPythonApplication rec {
     libxrandr
     libxrender
     libxres
-    xorg.libXtst
+    libxtst
     xorgproto
   ]
   ++ (with gst_all_1; [
diff --git a/pkgs/by-name/xs/xsnow/package.nix b/pkgs/by-name/xs/xsnow/package.nix
index fea79b29df1a..4f26f06c539c 100644
--- a/pkgs/by-name/xs/xsnow/package.nix
+++ b/pkgs/by-name/xs/xsnow/package.nix
@@ -7,6 +7,7 @@
   wrapGAppsHook3,
   gtk3-x11,
   xorg,
+  libxtst,
   libxpm,
   libx11,
   libxkbcommon,
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     libx11
     libxpm
     xorg.libXt
-    xorg.libXtst
+    libxtst
   ];
 
   makeFlags = [ "gamesdir=$(out)/bin" ];
diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
index a25ba1626a25..d7b010ca453d 100644
--- a/pkgs/by-name/xu/xunlei-uos/package.nix
+++ b/pkgs/by-name/xu/xunlei-uos/package.nix
@@ -11,7 +11,7 @@
   gtk2,
   alsa-lib,
   dbus-glib,
-  libXtst,
+  libxtst,
   libxdamage,
   libxscrnsaver,
 }:
@@ -46,7 +46,7 @@ let
       gtk2
       alsa-lib
       dbus-glib
-      libXtst
+      libxtst
       libxdamage
       libxscrnsaver
     ];
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 81403fec2d5d..149e80c9412c 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libXt,
   libxaw,
-  libXtst,
+  libxtst,
   libxi,
   libxpm,
   pkg-config,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libXt
     libxaw
-    libXtst
+    libxtst
     xorgproto
     libxi
     Xaw3d
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index a8205551a4d0..9686804f66ee 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -203,7 +203,7 @@ let
       pkgs.libxfixes
       pkgs.libxrandr
       pkgs.libxrender
-      pkgs.xorg.libXtst
+      pkgs.libxtst
       pkgs.libxcb
       pkgs.libxshmfence
       pkgs.xorg.xcbutilcursor
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index a0679753e8a5..fd2fadf23788 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -12,7 +12,7 @@
   glib,
   gtk3,
   libGL,
-  xorg,
+  libxtst,
   libxrandr,
   libxi,
   libxfixes,
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
       libxfixes
       libxi
       libxrandr
-      xorg.libXtst
+      libxtst
       libxcb
       libgbm
       pango
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index 350507373287..ce80634d8e71 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -15,7 +15,7 @@
   gtk3,
   libGL,
   libva,
-  xorg,
+  libxtst,
   libxrandr,
   libxi,
   libxfixes,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
         libxfixes
         libxi
         libxrandr
-        xorg.libXtst
+        libxtst
         libxcb
         libgbm
         pango
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 5e6f6ad7ce21..881a374ff21a 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -53,7 +53,7 @@
   wayland-protocols,
   wayland-scanner,
   writeText,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -155,7 +155,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxcb
   ];
 
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index f6c9b21750ab..04a62049fd8d 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -11,7 +11,7 @@
   layer-shell-qt,
   libxdamage,
   libxdmcp,
-  libXtst,
+  libxtst,
   libdbusmenu,
   liblxqt,
   libpthread-stubs,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     layer-shell-qt
     libxdamage
     libxdmcp
-    libXtst
+    libxtst
     libdbusmenu
     liblxqt
     libpthread-stubs
diff --git a/pkgs/desktops/mate/mate-netbook/default.nix b/pkgs/desktops/mate/mate-netbook/default.nix
index 61e8b2a2b9a5..19d330f53c6c 100644
--- a/pkgs/desktops/mate/mate-netbook/default.nix
+++ b/pkgs/desktops/mate/mate-netbook/default.nix
@@ -7,7 +7,7 @@
   gtk3,
   libwnck,
   libfakekey,
-  libXtst,
+  libxtst,
   mate,
   wrapGAppsHook3,
   gitUpdater,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libwnck
     libfakekey
-    libXtst
+    libxtst
     mate.mate-panel
   ];
 
diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
index 06eed5cb86e9..ce3705193afb 100644
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ b/pkgs/desktops/mate/mate-session-manager/default.nix
@@ -8,7 +8,7 @@
   dbus-glib,
   systemd,
   libsm,
-  libXtst,
+  libxtst,
   glib,
   gtk3,
   libepoxy,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     systemd
     libsm
-    libXtst
+    libxtst
     gtk3
     mate-desktop
     mate-screensaver # for gsm_manager_init
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index a0246058b2d2..c24e427b5894 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -33,7 +33,7 @@
   libice,
   libxext,
   libxrender,
-  libXtst,
+  libxtst,
   libXt,
   libxi,
   libxinerama,
@@ -280,7 +280,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libxext
     libxrender
-    libXtst
+    libxtst
     libXt
     libxi
     libxinerama
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index 35a8a30315fa..8fe6a9f59b3a 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -17,7 +17,7 @@
   fontconfig,
   freetype,
   libffi,
-  xorg,
+  libxtst,
   libxrender,
   libxi,
   libxext,
@@ -71,7 +71,7 @@ let
       libxext
       libxi
       libxrender
-      xorg.libXtst
+      libxtst
       zlib
     ]
     ++ lib.optional stdenv.hostPlatform.isAarch32 libffi;
diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 4ac201cc8c73..3b3328f41944 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -15,6 +15,7 @@
   freetype,
   zlib,
   xorg,
+  libxtst,
   libxrender,
   libxi,
   libxext,
@@ -104,7 +105,7 @@ let
         libxext
         libxi
         libxrender
-        xorg.libXtst
+        libxtst
         xorg.libXxf86vm
         zlib
       ]
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index fa6d8b5dc38b..895fd5853341 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -14,7 +14,7 @@
   rdma-core,
   ucx,
   wayland,
-  xorg,
+  libxtst,
   libxrandr,
   libxdamage,
   libxcursor,
@@ -125,7 +125,7 @@ buildRedist (
       libxcursor
       libxdamage
       libxrandr
-      xorg.libXtst
+      libxtst
     ]
     # NOTE(@connorbaker): Seems to be required only for aarch64-linux.
     ++ lib.optionals (backendStdenv.hostPlatform.isAarch64 && cudaAtLeast "11.8") [
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index edd1a6ad5d01..3842e5bac21b 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -1988,13 +1988,13 @@ builtins.intersectAttrs super {
     ;
 
   webkit2gtk3-javascriptcore = lib.pipe super.webkit2gtk3-javascriptcore [
-    (addBuildDepend pkgs.xorg.libXtst)
+    (addBuildDepend pkgs.libxtst)
     (addBuildDepend pkgs.lerc)
     (overrideCabal { __onlyPropagateKnownPkgConfigModules = true; })
   ];
 
   gi-webkit2 = lib.pipe super.gi-webkit2 [
-    (addBuildDepend pkgs.xorg.libXtst)
+    (addBuildDepend pkgs.libxtst)
     (addBuildDepend pkgs.lerc)
     (overrideCabal { __onlyPropagateKnownPkgConfigModules = true; })
   ];
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 17a1026e2b07..a9c466b39ed2 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -21,7 +21,7 @@
       libxrandr
       libxcomposite
       libxcursor
-      xorg.libXtst
+      libxtst
       libxscrnsaver
     ]
   );
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index d5e23b1eb624..3087cff50443 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -47,7 +47,7 @@
   enableJack ? true,
   libjack2,
   enableX11 ? stdenv.hostPlatform.isLinux,
-  xorg,
+  libxtst,
   libxi,
   libxfixes,
   libxext,
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxdamage
-    xorg.libXtst
+    libxtst
     libxi
   ]
   ++ lib.optionals gtkSupport [
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index af8807f086d3..7e59defa4f05 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -28,7 +28,7 @@
   libxcursor,
   libxscrnsaver,
   libxrandr,
-  libXtst,
+  libxtst,
   fontconfig,
   freetype,
   harfbuzz,
@@ -386,7 +386,7 @@ qtModule (
       libxcursor
       libxrandr
       libpciaccess
-      libXtst
+      libxtst
       libxcomposite
       libxdamage
       libdrm
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 37fea967340d..725a0af943a5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -14,6 +14,7 @@
   ninja,
   libproxy,
   xorg,
+  libxtst,
   libxdmcp,
   zstd,
   double-conversion,
@@ -158,7 +159,7 @@ stdenv.mkDerivation rec {
     xcbutilrenderutil
     xcbutilwm
     libxdmcp
-    xorg.libXtst
+    libxtst
     xorg.xcbutilcursor
     libepoxy
   ]
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 7193f8127557..ac01102f18b2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxscrnsaver,
   libxrandr,
-  libXtst,
+  libxtst,
   libxshmfence,
   libxi,
   cups,
@@ -264,7 +264,7 @@ qtModule {
     libxcursor
     libxrandr
     libpciaccess
-    libXtst
+    libxtst
     libxcomposite
     libxdamage
     libdrm
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index b5829e32bf41..154b51d34da4 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -49,7 +49,7 @@ deployAndroidPackage {
       libxcursor
       libxi
       libxrender
-      xorg.libXtst
+      libxtst
       libice
       libsm
       libxkbfile
diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
index cbb5bfd0e922..f46ffe5b9f0e 100644
--- a/pkgs/development/mobile/androidenv/tools.nix
+++ b/pkgs/development/mobile/androidenv/tools.nix
@@ -65,7 +65,7 @@ deployAndroidPackage {
           with pkgs;
           [
             libx11
-            xorg.libXtst
+            libxtst
           ]
         )
       }
diff --git a/pkgs/development/python-modules/wxpython/4.2.nix b/pkgs/development/python-modules/wxpython/4.2.nix
index b0c024bf81b7..97d304fb1c17 100644
--- a/pkgs/development/python-modules/wxpython/4.2.nix
+++ b/pkgs/development/python-modules/wxpython/4.2.nix
@@ -27,7 +27,7 @@
   libGLU,
   libsm,
   libxinerama,
-  libXtst,
+  libxtst,
   libXxf86vm,
   libglvnd,
   libgbm,
@@ -104,7 +104,7 @@ buildPythonPackage rec {
     libGLU
     libsm
     libxinerama
-    libXtst
+    libxtst
     libXxf86vm
     libglvnd
     libgbm
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index e475eb427428..9971abba7097 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -65,7 +65,7 @@
   libossp_uuid,
   lxc,
   libpcap,
-  xorg,
+  libxtst,
   libxdmcp,
   libpthread-stubs,
   gtk3,
@@ -567,7 +567,7 @@ in
       pcre2
       libpthread-stubs
       libxdmcp
-      xorg.libXtst
+      libxtst
       libxkbcommon
       libepoxy
     ];
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 2b6ab2d6f581..838488ee21c7 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -34,7 +34,7 @@
   stdenv,
   systemd,
   udev,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -85,7 +85,7 @@ let
       libxi
       libxrandr
       libxrender
-      xorg.libXtst
+      libxtst
       libxshmfence
       # libnw-specific (not chromium dependencies)
       ffmpeg
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 4ab6bf1a25fe..71c8699e1484 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -3,7 +3,7 @@
   mkKdeDerivation,
   replaceVars,
   fontconfig,
-  xorg,
+  libxtst,
   libxft,
   libxcursor,
   libsm,
@@ -61,7 +61,7 @@ mkKdeDerivation {
 
     libsm
     libxcursor
-    xorg.libXtst
+    libxtst
     libxft
 
     gpsd
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index 2310d857034e..a50581329a0b 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -11,7 +11,7 @@
   wrapQtAppsHook,
   autoPatchelfHook,
   libx11,
-  libXtst,
+  libxtst,
   libxi,
   libxrandr,
   libxinerama,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libusb1
     libx11
-    libXtst
+    libxtst
     libxi
     libxrandr
     libxinerama
diff --git a/pkgs/servers/misc/qremotecontrol-server/default.nix b/pkgs/servers/misc/qremotecontrol-server/default.nix
index 6114f32fdd35..0c4a5a1c60ef 100644
--- a/pkgs/servers/misc/qremotecontrol-server/default.nix
+++ b/pkgs/servers/misc/qremotecontrol-server/default.nix
@@ -5,7 +5,7 @@
   qmake,
   wrapQtAppsHook,
   qtbase,
-  xorg,
+  libxtst,
 }:
 
 stdenv.mkDerivation {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     qtbase
-    xorg.libXtst
+    libxtst
   ];
 
   postPatch = ''
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index d5d2eb7b2776..f0cb92c52684 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -7,7 +7,7 @@
   libtool,
   makeWrapper,
   perlPackages,
-  xorg,
+  libxtst,
   libxi,
   libx11,
   libsm,
@@ -148,7 +148,7 @@ stdenv.mkDerivation rec {
       libsm
       libx11
       libxi
-      xorg.libXtst
+      libxtst
     ]
     ++ lib.optional useSystemd systemd
     ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/tools/X11/virtualgl/lib.nix b/pkgs/tools/X11/virtualgl/lib.nix
index 4b1ca10a4349..5b308568083d 100644
--- a/pkgs/tools/X11/virtualgl/lib.nix
+++ b/pkgs/tools/X11/virtualgl/lib.nix
@@ -6,7 +6,7 @@
   libGL,
   libGLU,
   libXv,
-  libXtst,
+  libxtst,
   libxi,
   libjpeg_turbo,
   fltk,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libGLU
     fltk
     libXv
-    libXtst
+    libxtst
     libxi
     xorg.xcbutilkeysyms
     opencl-headers
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
index 3ed12a347bfc..25fde5ca0b40 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
@@ -22,7 +22,7 @@
   libepoxy,
   dbus,
   at-spi2-core,
-  libXtst,
+  libxtst,
   withGTK2 ? false,
 }:
 
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     libepoxy
     dbus
     at-spi2-core
-    libXtst
+    libxtst
   ]
   ++ lib.optional withGTK2 gtk2;
 
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index adf43ad5a74b..926af6d0cd00 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  xorg,
+  libxtst,
   pkg-config,
   wrapGAppsHook3,
   go,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    xorg.libXtst
+    libxtst
   ];
 
   preConfigure = ''
diff --git a/pkgs/tools/misc/antimicrox/default.nix b/pkgs/tools/misc/antimicrox/default.nix
index fef3147a5641..bc4ced40e54f 100644
--- a/pkgs/tools/misc/antimicrox/default.nix
+++ b/pkgs/tools/misc/antimicrox/default.nix
@@ -6,7 +6,7 @@
   pkg-config,
   SDL2,
   qttools,
-  xorg,
+  libxtst,
   fetchFromGitHub,
   itstool,
   udevCheckHook,
@@ -33,7 +33,7 @@ mkDerivation rec {
   buildInputs = [
     SDL2
     qttools
-    xorg.libXtst
+    libxtst
   ];
 
   postPatch = ''
diff --git a/pkgs/tools/misc/qjoypad/default.nix b/pkgs/tools/misc/qjoypad/default.nix
index 6a1b2b8104bf..ba8e16bffcc5 100644
--- a/pkgs/tools/misc/qjoypad/default.nix
+++ b/pkgs/tools/misc/qjoypad/default.nix
@@ -5,7 +5,7 @@
   pkg-config,
   cmake,
   libx11,
-  libXtst,
+  libxtst,
   qtbase,
   qttools,
   qtx11extras,
@@ -33,7 +33,7 @@ mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXtst
+    libxtst
     qtbase
     qtx11extras
   ];
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 2c2754f2458b..dc3ae3bec622 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -22,7 +22,7 @@
   nss,
   pango,
   systemd,
-  xorg,
+  libxtst,
   libxscrnsaver,
   libxrender,
   libxrandr,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libxi
     libxrandr
     libxrender
-    xorg.libXtst
+    libxtst
     libxcb
     libdrm
     libgbm
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6d5c120fed22..bc9350e82d47 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38239,7 +38239,7 @@ with self;
       pkgs.libx11
       pkgs.libxi
       pkgs.xorg.libXt
-      pkgs.xorg.libXtst
+      pkgs.libxtst
     ];
     NIX_CFLAGS_LINK = "-lX11";
     doCheck = false; # requires an X server
