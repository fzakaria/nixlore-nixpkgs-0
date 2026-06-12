From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] treewide: Adjustments after PR rebase
Date: Fri, 12 Jun 2026 23:05:43 +0000
Message-ID: <531180.patch.3e76bcaba713@nixpkgs.nixlore.dev>
In-Reply-To: <531180@nixpkgs.nixlore.dev>
References: <531180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531180/commits/3e76bcaba713ac0eefbbb05d686da52769f63416
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Entirely guided by nixpkgs-vet and `nix-build ci -A eval.singleSystem`
(on x86_64-linux)
---
 .../plugins/non-generated/mirth/default.nix   |   1 +
 .../editors/vscode/extensions/default.nix     |   1 +
 pkgs/by-name/ac/actionlint/package.nix        |   1 +
 pkgs/by-name/al/alsa-firmware/package.nix     |   1 -
 pkgs/by-name/al/alsa-plugins/package.nix      |   1 -
 pkgs/by-name/ap/apktool/package.nix           |   1 -
 pkgs/by-name/be/bees/package.nix              |   1 +
 .../by-name/bi/biber-for-tectonic/package.nix |   1 +
 pkgs/by-name/bi/biber/package.nix             |   1 +
 pkgs/by-name/bl/blackfire/package.nix         |   1 -
 pkgs/by-name/bl/blackfire/php-probe.nix       |   1 -
 pkgs/by-name/bl/blas/package.nix              |   1 +
 pkgs/by-name/bl/blitz/package.nix             |   1 +
 pkgs/by-name/bo/bolt/package.nix              |   1 +
 pkgs/by-name/bs/bsdbuild/package.nix          |   1 -
 pkgs/by-name/ca/cantarell-fonts/package.nix   |   1 +
 pkgs/by-name/ca/catt/package.nix              |   1 +
 pkgs/by-name/ci/circom/package.nix            |   1 +
 pkgs/by-name/cm/cmake/package.nix             |   1 +
 pkgs/by-name/co/commafeed/package.nix         |   1 -
 pkgs/by-name/cp/cppcheck/package.nix          |   1 -
 pkgs/by-name/cp/cppzmq/package.nix            |   1 -
 pkgs/by-name/cr/crossfire-arch/package.nix    |   1 +
 pkgs/by-name/cr/crossfire-maps/package.nix    |   1 +
 pkgs/by-name/cr/crossfire-server/package.nix  |   1 +
 pkgs/by-name/cr/crunch/package.nix            |   1 +
 pkgs/by-name/ct/ctagsWrapped/package.nix      |   4 +-
 pkgs/by-name/dj/djhtml/package.nix            |   1 +
 pkgs/by-name/dr/dracut/package.nix            |   1 -
 pkgs/by-name/dr/dropbox/package.nix           |   1 +
 pkgs/by-name/ds/dsseries/package.nix          |   1 +
 pkgs/by-name/en/endlessh-go/package.nix       |   1 +
 pkgs/by-name/es/es/package.nix                |   1 +
 pkgs/by-name/fr/freetype/package.nix          |   1 +
 pkgs/by-name/fz/fzssh/package.nix             |   1 +
 .../ga/gauge/plugins/dotnet/default.nix       |   1 +
 pkgs/by-name/ga/gauge/plugins/go/default.nix  |   1 +
 .../by-name/ga/gauge/plugins/java/default.nix |   1 +
 pkgs/by-name/ga/gauge/plugins/js/default.nix  |   1 +
 .../by-name/ga/gauge/plugins/ruby/default.nix |   1 +
 .../ga/gauge/plugins/screenshot/default.nix   |   1 +
 pkgs/by-name/gi/ginac/package.nix             |   1 +
 pkgs/by-name/go/goocanvasmm2/package.nix      |   1 -
 pkgs/by-name/gr/grantlee/package.nix          |   1 +
 .../gr/gren/generated-backend-package.nix     |   1 +
 pkgs/by-name/gr/grpc/package.nix              |   1 +
 pkgs/by-name/gt/gtkgreet/package.nix          |   1 -
 pkgs/by-name/hp/hplip/package.nix             |   1 +
 .../hy/hydrogen-web-unwrapped/package.nix     |   1 +
 pkgs/by-name/ib/ibus/package.nix              |   1 +
 pkgs/by-name/in/inform7/package.nix           |   1 +
 pkgs/by-name/in/inxi/package.nix              |   1 -
 pkgs/by-name/iw/iw/package.nix                |   1 -
 pkgs/by-name/js/jsoncpp/package.nix           |   1 +
 pkgs/by-name/ke/keepass-keeagent/package.nix  |   1 +
 .../ke/keepass-keepasshttp/package.nix        |   1 +
 pkgs/by-name/ku/kuma-experimental/package.nix |  20 +-
 pkgs/by-name/la/lapack/package.nix            |   1 +
 pkgs/by-name/lh/lha/package.nix               |   1 +
 .../li/libchamplain_libsoup3/package.nix      |   1 -
 pkgs/by-name/li/libdbusmenu-qt5/package.nix   |   1 +
 pkgs/by-name/li/libfm/package.nix             |   1 +
 pkgs/by-name/li/libtransmission_4/package.nix |  14 +-
 pkgs/by-name/li/libusbsio/package.nix         |   1 +
 pkgs/by-name/li/libuv/package.nix             |   1 -
 pkgs/by-name/li/libxkbcommon_8/package.nix    |   1 +
 pkgs/by-name/lo/log4shib/package.nix          |   1 -
 pkgs/by-name/ma/mailspring/libetpan.nix       |   1 +
 pkgs/by-name/ma/mailspring/mailcore2.nix      |   1 +
 pkgs/by-name/ma/mailspring/mailsync.nix       |   1 +
 pkgs/by-name/ma/mailspring/package.nix        |   1 +
 pkgs/by-name/me/media-player-info/package.nix |   1 +
 pkgs/by-name/me/menu-cache/package.nix        |   1 +
 pkgs/by-name/mo/moonfire-nvr/package.nix      |   1 +
 pkgs/by-name/nt/ntfs3g/package.nix            |   1 -
 pkgs/by-name/op/openlibm/package.nix          |   1 +
 .../op/openshadinglanguage/package.nix        |   1 -
 pkgs/by-name/op/openwsman/package.nix         |   1 +
 pkgs/by-name/op/optifine/package.nix          |  10 +-
 pkgs/by-name/ow/owmods-gui/package.nix        |   1 +
 pkgs/by-name/pc/pcmanfm/package.nix           |   1 +
 pkgs/by-name/pc/pcre2/package.nix             |   1 +
 pkgs/by-name/pi/pigz/package.nix              |   1 -
 pkgs/by-name/pi/piped/package.nix             |   1 +
 pkgs/by-name/pr/precice/package.nix           |   1 -
 .../pu/pulseaudio-module-xrdp/package.nix     |   1 +
 pkgs/by-name/qt/qtgreet/package.nix           |   1 -
 .../re/reattach-to-user-namespace/package.nix |   1 +
 pkgs/by-name/re/redo/package.nix              |   1 +
 pkgs/by-name/rp/rpcbind/package.nix           |   1 -
 pkgs/by-name/sa/salmon/package.nix            |   1 +
 pkgs/by-name/sb/sblim-sfcc/package.nix        |   1 +
 pkgs/by-name/sc/scrot/package.nix             |   1 -
 pkgs/by-name/sh/shadowsocks-libev/package.nix |   1 -
 pkgs/by-name/si/signal-cli/libsignal-jni.nix  |   1 +
 pkgs/by-name/ss/sshfs-fuse/package.nix        |   1 +
 pkgs/by-name/st/storm/package.nix             |   1 +
 pkgs/by-name/st/stuffbin/package.nix          |   1 +
 pkgs/by-name/su/suitesparse/package.nix       |   1 +
 pkgs/by-name/sw/sway-unwrapped/package.nix    |   1 -
 pkgs/by-name/ta/taglib/package.nix            |   1 +
 pkgs/by-name/ta/taglib_1/package.nix          |   1 +
 pkgs/by-name/tu/tuigreet/package.nix          |   1 -
 pkgs/by-name/uh/uhttpmock/package.nix         |   1 -
 pkgs/by-name/un/undmg/package.nix             |   1 +
 pkgs/by-name/un/unpackerr/package.nix         |   1 +
 pkgs/by-name/us/usbmuxd/package.nix           |   1 -
 pkgs/by-name/vc/vcs/package.nix               |   1 +
 pkgs/by-name/vi/vim-startuptime/package.nix   |   1 +
 pkgs/by-name/vl/vlc/package.nix               |   1 -
 pkgs/by-name/vn/vnstat/package.nix            |   1 -
 pkgs/by-name/we/wemeet/package.nix            |   1 +
 pkgs/by-name/wl/wlgreet/package.nix           |   1 -
 pkgs/by-name/xa/xauth/package.nix             |   1 -
 pkgs/by-name/xd/xdotool/package.nix           |   1 -
 pkgs/by-name/xe/xev/package.nix               |   1 -
 pkgs/by-name/xf/xf86-input-evdev/package.nix  |   1 -
 .../xf/xf86-input-libinput/package.nix        |   1 -
 pkgs/by-name/xi/xinput/package.nix            |   1 -
 pkgs/by-name/xo/xorg-server/package.nix       |   1 -
 pkgs/by-name/xp/xpra-html5/package.nix        |   1 +
 pkgs/by-name/xp/xprop/package.nix             |   1 -
 pkgs/by-name/xr/xrandr/package.nix            |   1 -
 pkgs/by-name/xr/xrdb/package.nix              |   1 -
 pkgs/by-name/xs/xset/package.nix              |   1 -
 pkgs/by-name/xs/xsetroot/package.nix          |   1 -
 pkgs/by-name/xw/xwin/package.nix              |   1 +
 pkgs/by-name/ze/zeno/package.nix              |   1 +
 pkgs/by-name/zn/znc/package.nix               |   1 +
 pkgs/data/misc/nixos-artwork/wallpapers.nix   |   2 +-
 pkgs/development/haskell-modules/hoogle.nix   |   1 +
 .../interpreters/supercollider/default.nix    |   1 -
 .../supercollider/plugins/sc3-plugins.nix     |   1 -
 pkgs/development/libraries/kdsoap/default.nix |   1 +
 .../libraries/polkit-qt-1/default.nix         |   1 +
 pkgs/development/libraries/qca/default.nix    |   1 +
 .../science/math/openblas/default.nix         |   1 +
 .../configargparse/default.nix                |   1 +
 .../python2-modules/sedparse/default.nix      |   1 +
 .../resholve/python2-modules/six/default.nix  |   1 +
 .../python2-modules/typing/default.nix        |   1 +
 .../ocaml-modules/amqp-client/async.nix       |   1 +
 .../ocaml-modules/amqp-client/default.nix     |   1 +
 .../ocaml-modules/amqp-client/lwt.nix         |   1 +
 .../ocaml-modules/benchmark/default.nix       |   1 +
 .../ocaml-modules/bisect_ppx/default.nix      |   1 +
 .../ocaml-modules/gluten/async.nix            |   1 +
 .../ocaml-modules/gluten/default.nix          |   1 +
 pkgs/development/ocaml-modules/gluten/eio.nix |   1 +
 .../ocaml-modules/gluten/mirage.nix           |   1 +
 .../ocaml-modules/ipaddr/cstruct.nix          |   1 +
 .../ocaml-modules/ipaddr/default.nix          |   1 +
 .../development/ocaml-modules/ipaddr/sexp.nix |   1 +
 pkgs/development/ocaml-modules/lun/ppx.nix    |   1 +
 .../ocaml-modules/macaddr/sexp.nix            |   1 +
 .../ocaml-modules/ocaml-gettext/camomile.nix  |   1 +
 .../ocaml-modules/odoc-parser/default.nix     |   1 +
 .../ocaml-modules/opam-client/default.nix     |   1 +
 .../ocaml-modules/opam-core/default.nix       |   1 +
 .../ocaml-modules/opam-format/default.nix     |   1 +
 .../ocaml-modules/opam-repository/default.nix |   1 +
 .../ocaml-modules/opam-solver/default.nix     |   1 +
 .../ocaml-modules/opam-state/default.nix      |   1 +
 pkgs/development/ocaml-modules/redis/lwt.nix  |   1 +
 .../argparse-addons/default.nix               |   1 +
 .../python-modules/atomman/default.nix        |   1 +
 .../azure-mgmt-domainregistration/default.nix |   1 +
 .../python-modules/bbox/default.nix           |   1 +
 .../python-modules/bincopy/default.nix        |   1 +
 .../python-modules/bubop/default.nix          |   1 +
 .../python-modules/cartopy/default.nix        |   1 -
 .../certbot-dns-cloudflare/default.nix        |   1 +
 .../cmsis-pack-manager/default.nix            |   1 +
 .../python-modules/distlib/default.nix        |   1 +
 .../python-modules/easydict/default.nix       |   1 -
 .../gradient-statsd/default.nix               |   1 -
 .../python-modules/hexdump/default.nix        |   1 +
 .../python-modules/hsh/default.nix            |   1 +
 .../python-modules/iisignature/default.nix    |   1 -
 .../jupyter-server-mathjax/default.nix        |   1 -
 .../python-modules/libear/default.nix         |   1 +
 .../python-modules/libsavitar/default.nix     |   1 -
 .../python-modules/libscanbuild/default.nix   |   1 +
 .../python-modules/libusbsio/default.nix      |   1 +
 .../python-modules/luigi/default.nix          |   1 +
 .../python-modules/masky/default.nix          |   1 +
 .../python-modules/mouseinfo/default.nix      |   1 +
 .../python-modules/mypy-protobuf/default.nix  |   1 +
 .../python-modules/naked/default.nix          |   1 +
 .../python-modules/netdata-pandas/default.nix |   1 +
 .../python-modules/nkdfu/default.nix          |   1 +
 .../python-modules/numpy-stl/default.nix      |   1 -
 .../python-modules/pyautogui/default.nix      |   1 +
 .../python-modules/pygetwindow/default.nix    |   1 +
 .../python-modules/pyocd/default.nix          |   1 +
 .../python-modules/pypemicro/default.nix      |   1 +
 .../python-modules/pyquaternion/default.nix   |   1 +
 .../python-modules/pyrect/default.nix         |   1 +
 .../python-modules/pyscreeze/default.nix      |   1 +
 .../python-modules/pyside2-tools/default.nix  |   1 -
 .../python-dbusmock/default.nix               |   1 +
 .../python-modules/pytweening/default.nix     |   1 +
 .../python-modules/pyudev/default.nix         |   1 +
 .../python-modules/qasync/default.nix         |   1 +
 .../python-modules/requests-ntlm/default.nix  |   1 +
 .../ripe-atlas-cousteau/default.nix           |   1 +
 .../ripe-atlas-sagan/default.nix              |   1 +
 .../python-modules/rustworkx/default.nix      |   1 +
 .../python-modules/snitun/default.nix         |   1 -
 .../sphinxcontrib-spelling/default.nix        |   1 +
 .../python-modules/spsdk/default.nix          |   1 +
 .../sqlalchemy-i18n/default.nix               |   1 -
 .../sqlalchemy-jsonfield/default.nix          |   1 +
 .../python-modules/svglib/default.nix         |   1 +
 .../tinyobjloader-py/default.nix              |   1 +
 .../python-modules/tqdm/default.nix           |   1 -
 .../python-modules/uefi-firmware/default.nix  |   1 -
 .../python-modules/yacs/default.nix           |   1 +
 .../python-modules/yamllint/default.nix       |   1 +
 .../rocm-modules/rocprofiler-sdk/default.nix  |   1 +
 .../tools/haskell/vaultenv/default.nix        |   1 +
 .../tools/ocaml/findlib/default.nix           |   1 +
 .../ibus-engines/ibus-anthy/default.nix       |   1 -
 .../ibus-engines/ibus-bamboo/default.nix      |   1 -
 .../ibus-engines/ibus-cangjie/default.nix     |   1 -
 .../ibus-engines/ibus-hangul/default.nix      |   1 -
 .../ibus-engines/ibus-libthai/default.nix     |   1 -
 .../ibus-engines/ibus-m17n/default.nix        |   1 -
 .../ibus-typing-booster/default.nix           |   1 -
 pkgs/tools/misc/gams/default.nix              |   1 -
 pkgs/top-level/all-packages.nix               | 321 ++++++++++--------
 pkgs/top-level/darwin-packages.nix            |   1 +
 pkgs/top-level/emscripten-packages.nix        |   3 +
 pkgs/top-level/lua-packages.nix               |   1 +
 pkgs/top-level/perl-packages.nix              |   2 +-
 pkgs/top-level/python-packages.nix            |  14 +-
 236 files changed, 394 insertions(+), 223 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
index 5ae69eec0fa5..8e7f2273a2b3 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/mirth/default.nix
@@ -7,5 +7,6 @@ vimUtils.buildVimPlugin {
   meta = {
     inherit (mirth.meta) homepage license;
     description = "Syntax highlighting & filetype detection for the Mirth programming language";
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 84a718c3fbb7..4946ba50f719 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2102,6 +2102,7 @@ let
           description = "Grafana Alloy support for VSCode";
           downloadPage = "https://marketplace.visualstudio.com/items?itemName=grafana.grafana-alloy";
           license = lib.licenses.asl20;
+          hasNoMaintainersButDependents = true;
         };
       };
 
diff --git a/pkgs/by-name/ac/actionlint/package.nix b/pkgs/by-name/ac/actionlint/package.nix
index 0b0b0e8b388d..047b32b0eed0 100644
--- a/pkgs/by-name/ac/actionlint/package.nix
+++ b/pkgs/by-name/ac/actionlint/package.nix
@@ -55,5 +55,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "actionlint";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index 4648407f231b..7b2ceb54fde1 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -64,6 +64,5 @@ stdenv.mkDerivation (finalAttrs: {
       binaryFirmware
       fromSource
     ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/al/alsa-plugins/package.nix b/pkgs/by-name/al/alsa-plugins/package.nix
index 859065cb0fe4..0cdecfd9b168 100644
--- a/pkgs/by-name/al/alsa-plugins/package.nix
+++ b/pkgs/by-name/al/alsa-plugins/package.nix
@@ -59,6 +59,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ap/apktool/package.nix b/pkgs/by-name/ap/apktool/package.nix
index 59909c221bbf..c801c6e4d82a 100644
--- a/pkgs/by-name/ap/apktool/package.nix
+++ b/pkgs/by-name/ap/apktool/package.nix
@@ -58,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ qrzbing ];
     platforms = with lib.platforms; unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/be/bees/package.nix b/pkgs/by-name/be/bees/package.nix
index 88c237730baf..5813a0b4c256 100644
--- a/pkgs/by-name/be/bees/package.nix
+++ b/pkgs/by-name/be/bees/package.nix
@@ -89,5 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/bi/biber-for-tectonic/package.nix b/pkgs/by-name/bi/biber-for-tectonic/package.nix
index baa7b05aeda7..ea04c00b89c4 100644
--- a/pkgs/by-name/bi/biber-for-tectonic/package.nix
+++ b/pkgs/by-name/bi/biber-for-tectonic/package.nix
@@ -56,5 +56,6 @@ in
         doronbehar
         bryango
       ];
+      hasNoMaintainersButDependents = false;
     };
   })
diff --git a/pkgs/by-name/bi/biber/package.nix b/pkgs/by-name/bi/biber/package.nix
index c1e5efd3b58b..c6ca0523476a 100644
--- a/pkgs/by-name/bi/biber/package.nix
+++ b/pkgs/by-name/bi/biber/package.nix
@@ -74,6 +74,7 @@ perlPackages.buildPerlModule {
     license = biberSource.meta.license;
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     mainProgram = "biber";
   };
 }
diff --git a/pkgs/by-name/bl/blackfire/package.nix b/pkgs/by-name/bl/blackfire/package.nix
index 91243894582a..84b370160b06 100644
--- a/pkgs/by-name/bl/blackfire/package.nix
+++ b/pkgs/by-name/bl/blackfire/package.nix
@@ -110,6 +110,5 @@ stdenv.mkDerivation rec {
       "i686-linux"
       "aarch64-darwin"
     ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/bl/blackfire/php-probe.nix b/pkgs/by-name/bl/blackfire/php-probe.nix
index c8574b249fa3..f92692913b0f 100644
--- a/pkgs/by-name/bl/blackfire/php-probe.nix
+++ b/pkgs/by-name/bl/blackfire/php-probe.nix
@@ -156,6 +156,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ spk ];
     platforms = lib.attrNames (lib.filterAttrs (_: v: v.hash ? ${phpMajor}) hashes);
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/bl/blas/package.nix b/pkgs/by-name/bl/blas/package.nix
index c0023957bcea..ad71b74d341d 100644
--- a/pkgs/by-name/bl/blas/package.nix
+++ b/pkgs/by-name/bl/blas/package.nix
@@ -193,6 +193,7 @@ stdenv.mkDerivation {
 
   meta = (blasProvider'.meta or { }) // {
     description = "${lib.getName blasProvider} with just the BLAS C and FORTRAN ABI";
+    hasNoMaintainersButDependents = true;
   };
 
   passthru = {
diff --git a/pkgs/by-name/bl/blitz/package.nix b/pkgs/by-name/bl/blitz/package.nix
index 980864761995..34beda0cb1bc 100644
--- a/pkgs/by-name/bl/blitz/package.nix
+++ b/pkgs/by-name/bl/blitz/package.nix
@@ -90,6 +90,7 @@ stdenv.mkDerivation rec {
       ];
     platforms = lib.platforms.unix;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     longDescription = ''
       Blitz++ is a C++ class library for scientific computing which provides
       performance on par with Fortran 77/90. It uses template techniques to
diff --git a/pkgs/by-name/bo/bolt/package.nix b/pkgs/by-name/bo/bolt/package.nix
index 5e797064e2a3..2e0369314558 100644
--- a/pkgs/by-name/bo/bolt/package.nix
+++ b/pkgs/by-name/bo/bolt/package.nix
@@ -102,5 +102,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/bs/bsdbuild/package.nix b/pkgs/by-name/bs/bsdbuild/package.nix
index e30deff6da86..78fac2c4a1f2 100644
--- a/pkgs/by-name/bs/bsdbuild/package.nix
+++ b/pkgs/by-name/bs/bsdbuild/package.nix
@@ -82,6 +82,5 @@ stdenv.mkDerivation (finalAttrs: {
 
     license = lib.licenses.bsd3;
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index 7f76dde8a522..8e854b7f32b5 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -43,5 +43,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.all;
     license = lib.licenses.ofl;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/ca/catt/package.nix b/pkgs/by-name/ca/catt/package.nix
index 88bff35b1931..3dd0e5986dbc 100644
--- a/pkgs/by-name/ca/catt/package.nix
+++ b/pkgs/by-name/ca/catt/package.nix
@@ -57,5 +57,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.bsd2;
     maintainers = [ lib.maintainers.aaravrav ];
     mainProgram = "catt";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ci/circom/package.nix b/pkgs/by-name/ci/circom/package.nix
index f0614c81400e..7b1c4c5b5426 100644
--- a/pkgs/by-name/ci/circom/package.nix
+++ b/pkgs/by-name/ci/circom/package.nix
@@ -25,5 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/iden3/circom/blob/${finalAttrs.src.rev}/RELEASES.md";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/cm/cmake/package.nix b/pkgs/by-name/cm/cmake/package.nix
index c57e4297060f..1c302231c15e 100644
--- a/pkgs/by-name/cm/cmake/package.nix
+++ b/pkgs/by-name/cm/cmake/package.nix
@@ -234,5 +234,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     mainProgram = "cmake";
     broken = (qt5UI && stdenv.hostPlatform.isDarwin);
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/co/commafeed/package.nix b/pkgs/by-name/co/commafeed/package.nix
index 7062fc64e757..2c612dc46847 100644
--- a/pkgs/by-name/co/commafeed/package.nix
+++ b/pkgs/by-name/co/commafeed/package.nix
@@ -112,6 +112,5 @@ maven.buildMavenPackage {
     mainProgram = "commafeed";
     maintainers = with lib.maintainers; [ svrana ];
     broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/cp/cppcheck/package.nix b/pkgs/by-name/cp/cppcheck/package.nix
index 7de3f81f515b..7bbc88bff597 100644
--- a/pkgs/by-name/cp/cppcheck/package.nix
+++ b/pkgs/by-name/cp/cppcheck/package.nix
@@ -109,6 +109,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ l33tname ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/cp/cppzmq/package.nix b/pkgs/by-name/cp/cppzmq/package.nix
index fb49e04328aa..850690aabbfb 100644
--- a/pkgs/by-name/cp/cppzmq/package.nix
+++ b/pkgs/by-name/cp/cppzmq/package.nix
@@ -34,6 +34,5 @@ stdenv.mkDerivation (finalAttrs: {
       panicgh
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/cr/crossfire-arch/package.nix b/pkgs/by-name/cr/crossfire-arch/package.nix
index f0757abf53de..dd60ad9531f6 100644
--- a/pkgs/by-name/cr/crossfire-arch/package.nix
+++ b/pkgs/by-name/cr/crossfire-arch/package.nix
@@ -30,5 +30,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-maps/package.nix b/pkgs/by-name/cr/crossfire-maps/package.nix
index 703a6e3346c9..50ef92263404 100644
--- a/pkgs/by-name/cr/crossfire-maps/package.nix
+++ b/pkgs/by-name/cr/crossfire-maps/package.nix
@@ -30,5 +30,6 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-server/package.nix b/pkgs/by-name/cr/crossfire-server/package.nix
index 7de376706186..4f52ccaad349 100644
--- a/pkgs/by-name/cr/crossfire-server/package.nix
+++ b/pkgs/by-name/cr/crossfire-server/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/cr/crunch/package.nix b/pkgs/by-name/cr/crunch/package.nix
index 0b328ac4dcb0..7ed55e3a8240 100644
--- a/pkgs/by-name/cr/crunch/package.nix
+++ b/pkgs/by-name/cr/crunch/package.nix
@@ -35,5 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ct/ctagsWrapped/package.nix b/pkgs/by-name/ct/ctagsWrapped/package.nix
index b3734bbf06a4..7fdf7c5a0298 100644
--- a/pkgs/by-name/ct/ctagsWrapped/package.nix
+++ b/pkgs/by-name/ct/ctagsWrapped/package.nix
@@ -28,7 +28,9 @@ writeTextFile {
   '';
   derivationArgs = {
     # Inherit the metadata from the parent `ctags` derivation.
-    inherit (ctags) meta;
+    meta = ctags.meta // {
+      hasNoMaintainersButDependents = false;
+    };
 
     passthru = {
       # `ctagsWrapped` exists for backwards compatibility; ctagsWrapped used to be an attrset and
diff --git a/pkgs/by-name/dj/djhtml/package.nix b/pkgs/by-name/dj/djhtml/package.nix
index 8c4eaf02efc3..da84586749bc 100644
--- a/pkgs/by-name/dj/djhtml/package.nix
+++ b/pkgs/by-name/dj/djhtml/package.nix
@@ -26,5 +26,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
     mainProgram = "djhtml";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
index c2e1fd44fd09..57f85726ecc6 100644
--- a/pkgs/by-name/dr/dracut/package.nix
+++ b/pkgs/by-name/dr/dracut/package.nix
@@ -128,6 +128,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ tbutter ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/dr/dropbox/package.nix b/pkgs/by-name/dr/dropbox/package.nix
index 2e399f026162..1f80fc85c317 100644
--- a/pkgs/by-name/dr/dropbox/package.nix
+++ b/pkgs/by-name/dr/dropbox/package.nix
@@ -117,5 +117,6 @@ buildFHSEnv {
     maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "dropbox";
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/ds/dsseries/package.nix b/pkgs/by-name/ds/dsseries/package.nix
index a708c1fccf0b..8763d0e0f868 100644
--- a/pkgs/by-name/ds/dsseries/package.nix
+++ b/pkgs/by-name/ds/dsseries/package.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/en/endlessh-go/package.nix b/pkgs/by-name/en/endlessh-go/package.nix
index 89b0647bc23c..f53bfbc592f3 100644
--- a/pkgs/by-name/en/endlessh-go/package.nix
+++ b/pkgs/by-name/en/endlessh-go/package.nix
@@ -35,6 +35,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/shizunge/endlessh-go/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     mainProgram = "endlessh-go";
   };
 })
diff --git a/pkgs/by-name/es/es/package.nix b/pkgs/by-name/es/es/package.nix
index f3f8cac014f0..38f219c63d14 100644
--- a/pkgs/by-name/es/es/package.nix
+++ b/pkgs/by-name/es/es/package.nix
@@ -41,6 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.publicDomain;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 
   passthru = {
diff --git a/pkgs/by-name/fr/freetype/package.nix b/pkgs/by-name/fr/freetype/package.nix
index 0a6c98762ef0..f44d86a63d12 100644
--- a/pkgs/by-name/fr/freetype/package.nix
+++ b/pkgs/by-name/fr/freetype/package.nix
@@ -197,5 +197,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     pkgConfigModules = [ "freetype2" ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/fz/fzssh/package.nix b/pkgs/by-name/fz/fzssh/package.nix
index fa0b1ac2cc6a..945a1dc7d938 100644
--- a/pkgs/by-name/fz/fzssh/package.nix
+++ b/pkgs/by-name/fz/fzssh/package.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ iedame ];
     pkgConfigModules = [ "libfzssh-client" ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
index f7af223bb884..6c3a7d3592ff 100644
--- a/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/dotnet/default.nix
@@ -20,6 +20,7 @@ makeGaugePlugin {
     homepage = "https://github.com/getgauge/gauge-dotnet/";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     inherit (gauge-unwrapped.meta) platforms;
   };
diff --git a/pkgs/by-name/ga/gauge/plugins/go/default.nix b/pkgs/by-name/ga/gauge/plugins/go/default.nix
index a766b71a0117..6f77beed16c7 100644
--- a/pkgs/by-name/ga/gauge/plugins/go/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/go/default.nix
@@ -14,6 +14,7 @@ makeGaugePlugin {
     homepage = "https://github.com/getgauge-contrib/gauge-go";
     license = lib.licenses.gpl3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/java/default.nix b/pkgs/by-name/ga/gauge/plugins/java/default.nix
index 662d80a47c24..bf2af313a0ac 100644
--- a/pkgs/by-name/ga/gauge/plugins/java/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/java/default.nix
@@ -14,6 +14,7 @@ makeGaugePlugin {
     homepage = "https://github.com/getgauge/gauge-java/";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     sourceProvenance = with lib.sourceTypes; [
       # Native binary written in go
       binaryNativeCode
diff --git a/pkgs/by-name/ga/gauge/plugins/js/default.nix b/pkgs/by-name/ga/gauge/plugins/js/default.nix
index d65139b31323..5fa3ad4624e1 100644
--- a/pkgs/by-name/ga/gauge/plugins/js/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/js/default.nix
@@ -39,5 +39,6 @@ buildNpmPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
     inherit (gauge-unwrapped.meta) platforms;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/ga/gauge/plugins/ruby/default.nix b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
index 17d1976f0de1..b9bbe73f7263 100644
--- a/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/ruby/default.nix
@@ -14,6 +14,7 @@ makeGaugePlugin {
     homepage = "https://github.com/getgauge/gauge-ruby/";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
index c6572efbc623..afde59edfa30 100644
--- a/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
+++ b/pkgs/by-name/ga/gauge/plugins/screenshot/default.nix
@@ -14,6 +14,7 @@ makeGaugePlugin {
     homepage = "https://github.com/getgauge/gauge_screenshot/";
     license = lib.licenses.gpl3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "aarch64-darwin"
diff --git a/pkgs/by-name/gi/ginac/package.nix b/pkgs/by-name/gi/ginac/package.nix
index 1937b6577fa4..ae5a0858097e 100644
--- a/pkgs/by-name/gi/ginac/package.nix
+++ b/pkgs/by-name/gi/ginac/package.nix
@@ -45,5 +45,6 @@ gccStdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/go/goocanvasmm2/package.nix b/pkgs/by-name/go/goocanvasmm2/package.nix
index 17e88c91c364..94faf8e97756 100644
--- a/pkgs/by-name/go/goocanvasmm2/package.nix
+++ b/pkgs/by-name/go/goocanvasmm2/package.nix
@@ -43,6 +43,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl2;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/gr/grantlee/package.nix b/pkgs/by-name/gr/grantlee/package.nix
index 23ce6dd3f565..3cfbc650e991 100644
--- a/pkgs/by-name/gr/grantlee/package.nix
+++ b/pkgs/by-name/gr/grantlee/package.nix
@@ -69,5 +69,6 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     license = lib.licenses.lgpl21;
     inherit (qt5.qtbase.meta) platforms;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/gr/gren/generated-backend-package.nix b/pkgs/by-name/gr/gren/generated-backend-package.nix
index a097c4ec8656..10cb358d5568 100644
--- a/pkgs/by-name/gr/gren/generated-backend-package.nix
+++ b/pkgs/by-name/gr/gren/generated-backend-package.nix
@@ -85,4 +85,5 @@ mkDerivation {
   description = "The `gren` command line interface";
   license = lib.meta.getLicenseFromSpdxId "BSD-3-Clause";
   mainProgram = "gren";
+  hasNoMaintainersButDependents = true;
 }
diff --git a/pkgs/by-name/gr/grpc/package.nix b/pkgs/by-name/gr/grpc/package.nix
index a96e67bce6a9..02f3840644ff 100644
--- a/pkgs/by-name/gr/grpc/package.nix
+++ b/pkgs/by-name/gr/grpc/package.nix
@@ -160,5 +160,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://grpc.io/";
     platforms = lib.platforms.all;
     changelog = "https://github.com/grpc/grpc/releases/tag/v${finalAttrs.version}";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/gt/gtkgreet/package.nix b/pkgs/by-name/gt/gtkgreet/package.nix
index 0969dc60655d..dad670c71fe9 100644
--- a/pkgs/by-name/gt/gtkgreet/package.nix
+++ b/pkgs/by-name/gt/gtkgreet/package.nix
@@ -64,6 +64,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "gtkgreet";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/hp/hplip/package.nix b/pkgs/by-name/hp/hplip/package.nix
index a1ba05bc6115..e6400e957aa0 100644
--- a/pkgs/by-name/hp/hplip/package.nix
+++ b/pkgs/by-name/hp/hplip/package.nix
@@ -377,5 +377,6 @@ python3Packages.buildPythonApplication {
         ];
     platforms = lib.attrNames hplipPlatforms;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix b/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
index 56ba1f6bfe34..1311825cb857 100644
--- a/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
+++ b/pkgs/by-name/hy/hydrogen-web-unwrapped/package.nix
@@ -70,5 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.all;
     inherit (olm.meta) knownVulnerabilities;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ib/ibus/package.nix b/pkgs/by-name/ib/ibus/package.nix
index 0ecea6d713a3..d26660244252 100644
--- a/pkgs/by-name/ib/ibus/package.nix
+++ b/pkgs/by-name/ib/ibus/package.nix
@@ -251,5 +251,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     mainProgram = "ibus";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/in/inform7/package.nix b/pkgs/by-name/in/inform7/package.nix
index 72c8520aea40..b440e62106e6 100644
--- a/pkgs/by-name/in/inform7/package.nix
+++ b/pkgs/by-name/in/inform7/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation {
     # never built on aarch64-darwin since first introduction in nixpkgs
     broken =
       stdenv.hostPlatform.isDarwin || (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/in/inxi/package.nix b/pkgs/by-name/in/inxi/package.nix
index dce8a0527f25..5ac6b51c1ede 100644
--- a/pkgs/by-name/in/inxi/package.nix
+++ b/pkgs/by-name/in/inxi/package.nix
@@ -113,6 +113,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     mainProgram = "inxi";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/iw/iw/package.nix b/pkgs/by-name/iw/iw/package.nix
index 7c5ac0389670..8e73ef791494 100644
--- a/pkgs/by-name/iw/iw/package.nix
+++ b/pkgs/by-name/iw/iw/package.nix
@@ -43,6 +43,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/js/jsoncpp/package.nix b/pkgs/by-name/js/jsoncpp/package.nix
index 25d1bcdf8fe0..089244cd706c 100644
--- a/pkgs/by-name/js/jsoncpp/package.nix
+++ b/pkgs/by-name/js/jsoncpp/package.nix
@@ -66,5 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ hythera ];
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ke/keepass-keeagent/package.nix b/pkgs/by-name/ke/keepass-keeagent/package.nix
index 15f03677a70a..cc988d3b54c4 100644
--- a/pkgs/by-name/ke/keepass-keeagent/package.nix
+++ b/pkgs/by-name/ke/keepass-keeagent/package.nix
@@ -24,6 +24,7 @@ let
       platforms = with lib.platforms; linux;
       license = lib.licenses.gpl2;
       maintainers = [ ];
+      hasNoMaintainersButDependents = true;
     };
 
     pluginFilename = "KeeAgent.plgx";
diff --git a/pkgs/by-name/ke/keepass-keepasshttp/package.nix b/pkgs/by-name/ke/keepass-keepasshttp/package.nix
index 002f5f81729d..63ebefaf0402 100644
--- a/pkgs/by-name/ke/keepass-keepasshttp/package.nix
+++ b/pkgs/by-name/ke/keepass-keepasshttp/package.nix
@@ -26,6 +26,7 @@ let
       homepage = "https://github.com/pfn/keepasshttp";
       platforms = with lib.platforms; linux;
       license = lib.licenses.gpl3;
+      hasNoMaintainersButDependents = true;
     };
 
     pluginFilename = "KeePassHttp.plgx";
diff --git a/pkgs/by-name/ku/kuma-experimental/package.nix b/pkgs/by-name/ku/kuma-experimental/package.nix
index ce40b14f9fd2..85671b0b5db8 100644
--- a/pkgs/by-name/ku/kuma-experimental/package.nix
+++ b/pkgs/by-name/ku/kuma-experimental/package.nix
@@ -1,14 +1,20 @@
 {
   kuma,
+  noMaintainersNorDependents,
   ...
 }@args:
 
-kuma.override (
-  {
-    pname = "kuma-experimental";
-    isFull = true;
-    enableGateway = true;
+noMaintainersNorDependents (
+  kuma.override (
+    {
+      pname = "kuma-experimental";
+      isFull = true;
+      enableGateway = true;
 
-  }
-  // removeAttrs args [ "kuma" ]
+    }
+    // removeAttrs args [
+      "kuma"
+      "noMaintainersNorDependents"
+    ]
+  )
 )
diff --git a/pkgs/by-name/la/lapack/package.nix b/pkgs/by-name/la/lapack/package.nix
index 41ad359d895e..d76c9a282c65 100644
--- a/pkgs/by-name/la/lapack/package.nix
+++ b/pkgs/by-name/la/lapack/package.nix
@@ -42,6 +42,7 @@ stdenv.mkDerivation {
 
   meta = (lapackProvider'.meta or { }) // {
     description = "${lib.getName lapackProvider'} with just the LAPACK C and FORTRAN ABI";
+    hasNoMaintainersButDependents = true;
   };
 
   passthru = {
diff --git a/pkgs/by-name/lh/lha/package.nix b/pkgs/by-name/lh/lha/package.nix
index 5f97ee673d39..66c6f87aebac 100644
--- a/pkgs/by-name/lh/lha/package.nix
+++ b/pkgs/by-name/lh/lha/package.nix
@@ -38,5 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     # use).
     license = lib.licenses.unfree;
     mainProgram = "lha";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/li/libchamplain_libsoup3/package.nix b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
index 2578c4477b13..0f1449b98c9a 100644
--- a/pkgs/by-name/li/libchamplain_libsoup3/package.nix
+++ b/pkgs/by-name/li/libchamplain_libsoup3/package.nix
@@ -92,6 +92,5 @@ stdenv.mkDerivation rec {
       lib.teams.pantheon
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/li/libdbusmenu-qt5/package.nix b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
index 126c89c91404..c0c22ad98177 100644
--- a/pkgs/by-name/li/libdbusmenu-qt5/package.nix
+++ b/pkgs/by-name/li/libdbusmenu-qt5/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     inherit (libsForQt5.qtbase.meta) platforms;
     license = lib.licenses.lgpl2;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/li/libfm/package.nix b/pkgs/by-name/li/libfm/package.nix
index 69d652684143..d03fdef17850 100644
--- a/pkgs/by-name/li/libfm/package.nix
+++ b/pkgs/by-name/li/libfm/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     description = "Glib-based library for file management";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/libtransmission_4/package.nix b/pkgs/by-name/li/libtransmission_4/package.nix
index 28f48c830c03..41af7ac5c8be 100644
--- a/pkgs/by-name/li/libtransmission_4/package.nix
+++ b/pkgs/by-name/li/libtransmission_4/package.nix
@@ -1,7 +1,9 @@
-{ transmission_4 }:
+{ transmission_4, noMaintainersNorDependents }:
 
-transmission_4.override {
-  installLib = true;
-  enableDaemon = false;
-  enableCli = false;
-}
+noMaintainersNorDependents (
+  transmission_4.override {
+    installLib = true;
+    enableDaemon = false;
+    enableCli = false;
+  }
+)
diff --git a/pkgs/by-name/li/libusbsio/package.nix b/pkgs/by-name/li/libusbsio/package.nix
index 99af3eec1a9f..8c39b549f2ff 100644
--- a/pkgs/by-name/li/libusbsio/package.nix
+++ b/pkgs/by-name/li/libusbsio/package.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/li/libuv/package.nix b/pkgs/by-name/li/libuv/package.nix
index ab54b5fa0a0f..d8bc57b626cb 100644
--- a/pkgs/by-name/li/libuv/package.nix
+++ b/pkgs/by-name/li/libuv/package.nix
@@ -235,7 +235,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-40
     ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "libuv" finalAttrs.version;
-    hasNoMaintainersButDependents = true;
   };
 
 })
diff --git a/pkgs/by-name/li/libxkbcommon_8/package.nix b/pkgs/by-name/li/libxkbcommon_8/package.nix
index 7c96341eb86c..6b5593fe0521 100644
--- a/pkgs/by-name/li/libxkbcommon_8/package.nix
+++ b/pkgs/by-name/li/libxkbcommon_8/package.nix
@@ -106,5 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
       "xkbcommon-x11"
       "xkbregistry"
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/lo/log4shib/package.nix b/pkgs/by-name/lo/log4shib/package.nix
index 41c90764ae46..4496bfbc8bd3 100644
--- a/pkgs/by-name/lo/log4shib/package.nix
+++ b/pkgs/by-name/lo/log4shib/package.nix
@@ -34,6 +34,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ drawbu ];
     license = lib.licenses.lgpl21;
     homepage = "https://codeberg.org/Shibboleth/cpp-log4shib";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ma/mailspring/libetpan.nix b/pkgs/by-name/ma/mailspring/libetpan.nix
index 93341ca2145b..76abfc97ab6d 100644
--- a/pkgs/by-name/ma/mailspring/libetpan.nix
+++ b/pkgs/by-name/ma/mailspring/libetpan.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation {
     homepage = "https://github.com/Foundry376/Mailspring-Sync";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/ma/mailspring/mailcore2.nix b/pkgs/by-name/ma/mailspring/mailcore2.nix
index c3dccc1d0bc4..fc1db6122fcf 100644
--- a/pkgs/by-name/ma/mailspring/mailcore2.nix
+++ b/pkgs/by-name/ma/mailspring/mailcore2.nix
@@ -96,6 +96,7 @@ stdenv.mkDerivation {
     description = "Modified fork of the mailcore2 asynchronous C++ framework";
     homepage = "https://github.com/Foundry376/Mailspring-Sync";
     license = lib.licenses.gpl3Plus;
+    hasNoMaintainersButDependents = true;
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/ma/mailspring/mailsync.nix b/pkgs/by-name/ma/mailspring/mailsync.nix
index 6ea038ce6109..4b9cd6abc4be 100644
--- a/pkgs/by-name/ma/mailspring/mailsync.nix
+++ b/pkgs/by-name/ma/mailspring/mailsync.nix
@@ -126,6 +126,7 @@ stdenv.mkDerivation {
     description = "Email synchronization engine for Mailspring";
     homepage = "https://github.com/Foundry376/Mailspring-Sync";
     license = lib.licenses.gpl3Plus;
+    hasNoMaintainersButDependents = true;
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/ma/mailspring/package.nix b/pkgs/by-name/ma/mailspring/package.nix
index a017cb6ca462..4efd47d185ed 100644
--- a/pkgs/by-name/ma/mailspring/package.nix
+++ b/pkgs/by-name/ma/mailspring/package.nix
@@ -55,6 +55,7 @@ let
     meta = {
       description = "Node dependencies for the Mailspring electron frontend";
       license = lib.licenses.gpl3Plus;
+      hasNoMaintainersButDependents = true;
       platforms = [
         "x86_64-linux"
         "aarch64-linux"
diff --git a/pkgs/by-name/me/media-player-info/package.nix b/pkgs/by-name/me/media-player-info/package.nix
index 34f9e3bcf63e..59c6b8967aa5 100644
--- a/pkgs/by-name/me/media-player-info/package.nix
+++ b/pkgs/by-name/me/media-player-info/package.nix
@@ -45,5 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [ ];
     platforms = with lib.platforms; linux;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/me/menu-cache/package.nix b/pkgs/by-name/me/menu-cache/package.nix
index 1fa0e80dff11..1afb30a05ce1 100644
--- a/pkgs/by-name/me/menu-cache/package.nix
+++ b/pkgs/by-name/me/menu-cache/package.nix
@@ -37,5 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/mo/moonfire-nvr/package.nix b/pkgs/by-name/mo/moonfire-nvr/package.nix
index 5e1b7dd921d6..d2454d66ac8a 100644
--- a/pkgs/by-name/mo/moonfire-nvr/package.nix
+++ b/pkgs/by-name/mo/moonfire-nvr/package.nix
@@ -75,5 +75,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ nh2 ];
     mainProgram = "moonfire-nvr";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/nt/ntfs3g/package.nix b/pkgs/by-name/nt/ntfs3g/package.nix
index 604ccf67c4a4..05fa5f69138f 100644
--- a/pkgs/by-name/nt/ntfs3g/package.nix
+++ b/pkgs/by-name/nt/ntfs3g/package.nix
@@ -94,6 +94,5 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus # ntfs-3g itself
       lgpl2Plus # fuse-lite
     ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/op/openlibm/package.nix b/pkgs/by-name/op/openlibm/package.nix
index a420549684ab..cb2aa82aea38 100644
--- a/pkgs/by-name/op/openlibm/package.nix
+++ b/pkgs/by-name/op/openlibm/package.nix
@@ -31,5 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/op/openshadinglanguage/package.nix b/pkgs/by-name/op/openshadinglanguage/package.nix
index 46697551a267..713d05a6eccc 100644
--- a/pkgs/by-name/op/openshadinglanguage/package.nix
+++ b/pkgs/by-name/op/openshadinglanguage/package.nix
@@ -87,6 +87,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ lib.maintainers.amarshall ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/op/openwsman/package.nix b/pkgs/by-name/op/openwsman/package.nix
index 5dccd50555ad..6ac4e0c72e5d 100644
--- a/pkgs/by-name/op/openwsman/package.nix
+++ b/pkgs/by-name/op/openwsman/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://openwsman.github.io";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     platforms = lib.platforms.linux; # PAM is not available on Darwin
   };
 })
diff --git a/pkgs/by-name/op/optifine/package.nix b/pkgs/by-name/op/optifine/package.nix
index c339652e432f..d32f50233972 100644
--- a/pkgs/by-name/op/optifine/package.nix
+++ b/pkgs/by-name/op/optifine/package.nix
@@ -1,8 +1,16 @@
 {
   optifinePackages,
+  noMaintainersNorDependents,
   ...
 }@args:
 
 # The latest OptiFine; see default.nix.
 # Override arguments are passed on to generic.nix.
-optifinePackages.optifine-latest.override (removeAttrs args [ "optifinePackages" ])
+noMaintainersNorDependents (
+  optifinePackages.optifine-latest.override (
+    removeAttrs args [
+      "optifinePackages"
+      "noMaintainersNorDependents"
+    ]
+  )
+)
diff --git a/pkgs/by-name/ow/owmods-gui/package.nix b/pkgs/by-name/ow/owmods-gui/package.nix
index c241e851263c..f0ee2f4ea5e2 100644
--- a/pkgs/by-name/ow/owmods-gui/package.nix
+++ b/pkgs/by-name/ow/owmods-gui/package.nix
@@ -53,6 +53,7 @@ let
       description = "Web frontend for the Outer Wilds Mod Manager";
       homepage = "https://github.com/ow-mods/ow-mod-man/tree/main/owmods_gui/frontend";
       license = lib.licenses.gpl3Plus;
+      hasNoMaintainersButDependents = true;
     };
   };
 in
diff --git a/pkgs/by-name/pc/pcmanfm/package.nix b/pkgs/by-name/pc/pcmanfm/package.nix
index 4da19f012ac2..de33f5b9b6dd 100644
--- a/pkgs/by-name/pc/pcmanfm/package.nix
+++ b/pkgs/by-name/pc/pcmanfm/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "pcmanfm";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/pc/pcre2/package.nix b/pkgs/by-name/pc/pcre2/package.nix
index 084cf6589734..ca776661393d 100644
--- a/pkgs/by-name/pc/pcre2/package.nix
+++ b/pkgs/by-name/pc/pcre2/package.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       "libpcre2-32"
     ];
     identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "pcre" finalAttrs.version;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/pi/pigz/package.nix b/pkgs/by-name/pi/pigz/package.nix
index 1260b9e4b423..c2acff0cfe94 100644
--- a/pkgs/by-name/pi/pigz/package.nix
+++ b/pkgs/by-name/pi/pigz/package.nix
@@ -66,6 +66,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     license = lib.licenses.zlib;
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 0f5344adcef4..346f83fea6fd 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -51,6 +51,7 @@ buildNpmPackage rec {
     description = "Efficient and privacy-friendly YouTube frontend";
     maintainers = [ ];
     license = lib.licenses.agpl3Plus;
+    hasNoMaintainersButDependents = true;
   };
 
 }
diff --git a/pkgs/by-name/pr/precice/package.nix b/pkgs/by-name/pr/precice/package.nix
index 906cfd66d876..5e7999db30a2 100644
--- a/pkgs/by-name/pr/precice/package.nix
+++ b/pkgs/by-name/pr/precice/package.nix
@@ -67,6 +67,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ Scriptkiddi ];
     mainProgram = "precice-tools";
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
index 2d8f61780942..15ff73cd73b0 100644
--- a/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
+++ b/pkgs/by-name/pu/pulseaudio-module-xrdp/package.nix
@@ -61,5 +61,6 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     sourceProvenance = [ lib.sourceTypes.fromSource ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/qt/qtgreet/package.nix b/pkgs/by-name/qt/qtgreet/package.nix
index 5ef255d1515d..fd3200fa49f2 100644
--- a/pkgs/by-name/qt/qtgreet/package.nix
+++ b/pkgs/by-name/qt/qtgreet/package.nix
@@ -57,6 +57,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     mainProgram = "qtgreet";
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/re/reattach-to-user-namespace/package.nix b/pkgs/by-name/re/reattach-to-user-namespace/package.nix
index 0052507605f5..cffb92f48c17 100644
--- a/pkgs/by-name/re/reattach-to-user-namespace/package.nix
+++ b/pkgs/by-name/re/reattach-to-user-namespace/package.nix
@@ -32,5 +32,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.bsd2;
     maintainers = [ ];
     platforms = lib.platforms.darwin;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/re/redo/package.nix b/pkgs/by-name/re/redo/package.nix
index 2eeff75e1963..9e4d9ba9e45d 100644
--- a/pkgs/by-name/re/redo/package.nix
+++ b/pkgs/by-name/re/redo/package.nix
@@ -46,5 +46,6 @@ stdenv.mkDerivation {
     maintainers = [ ];
     mainProgram = "redo";
     platforms = lib.platforms.unix;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/rp/rpcbind/package.nix b/pkgs/by-name/rp/rpcbind/package.nix
index afb8cf89ba6f..e9faa1536330 100644
--- a/pkgs/by-name/rp/rpcbind/package.nix
+++ b/pkgs/by-name/rp/rpcbind/package.nix
@@ -52,6 +52,5 @@ stdenv.mkDerivation (finalAttrs: {
     longDescription = ''
       Universal addresses to RPC program number mapper.
     '';
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/sa/salmon/package.nix b/pkgs/by-name/sa/salmon/package.nix
index f63e4a0a48ef..e2adf6fbf1d1 100644
--- a/pkgs/by-name/sa/salmon/package.nix
+++ b/pkgs/by-name/sa/salmon/package.nix
@@ -122,5 +122,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/sb/sblim-sfcc/package.nix b/pkgs/by-name/sb/sblim-sfcc/package.nix
index cffff6669fc4..36657c85f4eb 100644
--- a/pkgs/by-name/sb/sblim-sfcc/package.nix
+++ b/pkgs/by-name/sb/sblim-sfcc/package.nix
@@ -28,6 +28,7 @@ stdenv.mkDerivation {
     homepage = "https://sourceforge.net/projects/sblim/";
     license = lib.licenses.epl10;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index d217024d30f2..8a86b4dc1b30 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -55,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ ethancedwards8 ];
     license = lib.licenses.mitAdvertising;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/sh/shadowsocks-libev/package.nix b/pkgs/by-name/sh/shadowsocks-libev/package.nix
index ab851e6c1184..32e950930093 100644
--- a/pkgs/by-name/sh/shadowsocks-libev/package.nix
+++ b/pkgs/by-name/sh/shadowsocks-libev/package.nix
@@ -103,6 +103,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ hmenke ];
     platforms = lib.platforms.all;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/si/signal-cli/libsignal-jni.nix b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
index 51fb3bc9eea4..361948297848 100644
--- a/pkgs/by-name/si/signal-cli/libsignal-jni.nix
+++ b/pkgs/by-name/si/signal-cli/libsignal-jni.nix
@@ -71,5 +71,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/signalapp/libsignal";
     license = lib.licenses.agpl3Only;
     platforms = lib.platforms.unix;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ss/sshfs-fuse/package.nix b/pkgs/by-name/ss/sshfs-fuse/package.nix
index 2181b51177c7..c3962bfc5b07 100644
--- a/pkgs/by-name/ss/sshfs-fuse/package.nix
+++ b/pkgs/by-name/ss/sshfs-fuse/package.nix
@@ -81,5 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.darwin ++ lib.platforms.linux;
     mainProgram = "sshfs";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/st/storm/package.nix b/pkgs/by-name/st/storm/package.nix
index 4036b8eca772..eeda54fa7e53 100644
--- a/pkgs/by-name/st/storm/package.nix
+++ b/pkgs/by-name/st/storm/package.nix
@@ -81,5 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/st/stuffbin/package.nix b/pkgs/by-name/st/stuffbin/package.nix
index 396b2354f640..9ff3fbe1033a 100644
--- a/pkgs/by-name/st/stuffbin/package.nix
+++ b/pkgs/by-name/st/stuffbin/package.nix
@@ -27,6 +27,7 @@ buildGo126Module (finalAttrs: {
     homepage = "https://github.com/knadh/stuffbin";
     changelog = "https://github.com/knadh/stuffbin/releases/tag/v${finalAttrs.version}";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     license = lib.licenses.mit;
   };
 })
diff --git a/pkgs/by-name/su/suitesparse/package.nix b/pkgs/by-name/su/suitesparse/package.nix
index 025d51b3510b..e6bbd14530c5 100644
--- a/pkgs/by-name/su/suitesparse/package.nix
+++ b/pkgs/by-name/su/suitesparse/package.nix
@@ -150,5 +150,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = [ ];
     platforms = with lib.platforms; unix;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/sw/sway-unwrapped/package.nix b/pkgs/by-name/sw/sway-unwrapped/package.nix
index c0ffe0ef5b15..44d3cc9ba7b7 100644
--- a/pkgs/by-name/sw/sway-unwrapped/package.nix
+++ b/pkgs/by-name/sw/sway-unwrapped/package.nix
@@ -144,6 +144,5 @@ stdenv.mkDerivation (finalAttrs: {
       sotormd
     ];
     mainProgram = "sway";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ta/taglib/package.nix b/pkgs/by-name/ta/taglib/package.nix
index 7c6b2fca01b5..9d4704ec4665 100644
--- a/pkgs/by-name/ta/taglib/package.nix
+++ b/pkgs/by-name/ta/taglib/package.nix
@@ -54,5 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
       "taglib_c"
     ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ta/taglib_1/package.nix b/pkgs/by-name/ta/taglib_1/package.nix
index 72ced5301a8b..54fc84c15a97 100644
--- a/pkgs/by-name/ta/taglib_1/package.nix
+++ b/pkgs/by-name/ta/taglib_1/package.nix
@@ -63,5 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
       "taglib_c"
     ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/tu/tuigreet/package.nix b/pkgs/by-name/tu/tuigreet/package.nix
index 4d5e2bbdadf4..689fa5b51ffe 100644
--- a/pkgs/by-name/tu/tuigreet/package.nix
+++ b/pkgs/by-name/tu/tuigreet/package.nix
@@ -44,6 +44,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
     mainProgram = "tuigreet";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/uh/uhttpmock/package.nix b/pkgs/by-name/uh/uhttpmock/package.nix
index c761e17a97dc..8e75049d775c 100644
--- a/pkgs/by-name/uh/uhttpmock/package.nix
+++ b/pkgs/by-name/uh/uhttpmock/package.nix
@@ -58,6 +58,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.lgpl21Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/un/undmg/package.nix b/pkgs/by-name/un/undmg/package.nix
index 4dfea9d61253..64429c7ff625 100644
--- a/pkgs/by-name/un/undmg/package.nix
+++ b/pkgs/by-name/un/undmg/package.nix
@@ -44,5 +44,6 @@ stdenv.mkDerivation {
     maintainers = [
     ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/un/unpackerr/package.nix b/pkgs/by-name/un/unpackerr/package.nix
index ade69a20fb19..c720c27b6540 100644
--- a/pkgs/by-name/un/unpackerr/package.nix
+++ b/pkgs/by-name/un/unpackerr/package.nix
@@ -45,5 +45,6 @@ buildGo127Module (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
     maintainers = with lib.maintainers; [ connor-grady ];
     mainProgram = "unpackerr";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/us/usbmuxd/package.nix b/pkgs/by-name/us/usbmuxd/package.nix
index 8ac4098a98b8..285df3350856 100644
--- a/pkgs/by-name/us/usbmuxd/package.nix
+++ b/pkgs/by-name/us/usbmuxd/package.nix
@@ -56,6 +56,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ ProxyVT ];
     mainProgram = "usbmuxd";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/vc/vcs/package.nix b/pkgs/by-name/vc/vcs/package.nix
index f9819bbf4f9f..b4ba8285c0af 100644
--- a/pkgs/by-name/vc/vcs/package.nix
+++ b/pkgs/by-name/vc/vcs/package.nix
@@ -56,5 +56,6 @@ stdenv.mkDerivation {
     maintainers = [ ];
     platforms = with lib.platforms; unix;
     mainProgram = "vcs";
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/by-name/vi/vim-startuptime/package.nix b/pkgs/by-name/vi/vim-startuptime/package.nix
index f47e236fcb1b..3a1ce824924a 100644
--- a/pkgs/by-name/vi/vim-startuptime/package.nix
+++ b/pkgs/by-name/vi/vim-startuptime/package.nix
@@ -34,5 +34,6 @@ buildGoModule (finalAttrs: {
     maintainers = [ ];
     license = lib.licenses.mit;
     mainProgram = "vim-startuptime";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index d1e5fd61bb00..a474cb764d74 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -329,6 +329,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = lib.platforms.linux;
     mainProgram = "vlc";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/vn/vnstat/package.nix b/pkgs/by-name/vn/vnstat/package.nix
index 36db8b4924eb..ebb7ee7f1231 100644
--- a/pkgs/by-name/vn/vnstat/package.nix
+++ b/pkgs/by-name/vn/vnstat/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://humdi.net/vnstat/";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ choco98 ];
-    hasNoMaintainersButDependents = true;
     platforms = lib.platforms.linux;
     sourceProvenance = with lib.sourceTypes; [ fromSource ];
   };
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index eef63935f7f9..814ac9e4f971 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -211,6 +211,7 @@ let
     meta = {
       description = "Fix for WeMeet Wayland camera preview rendering";
       license = lib.licenses.mit;
+      hasNoMaintainersButDependents = true;
     };
   };
 
diff --git a/pkgs/by-name/wl/wlgreet/package.nix b/pkgs/by-name/wl/wlgreet/package.nix
index ac4303527075..71cca52b2877 100644
--- a/pkgs/by-name/wl/wlgreet/package.nix
+++ b/pkgs/by-name/wl/wlgreet/package.nix
@@ -40,6 +40,5 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xa/xauth/package.nix b/pkgs/by-name/xa/xauth/package.nix
index bedc63d7829b..9882355e1bf7 100644
--- a/pkgs/by-name/xa/xauth/package.nix
+++ b/pkgs/by-name/xa/xauth/package.nix
@@ -55,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 861d346ebb6d..9ad891e94f99 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -55,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     platforms = with lib.platforms; unix;
     mainProgram = "xdotool";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xe/xev/package.nix b/pkgs/by-name/xe/xev/package.nix
index 0a3da6c24827..f432db6413eb 100644
--- a/pkgs/by-name/xe/xev/package.nix
+++ b/pkgs/by-name/xe/xev/package.nix
@@ -50,6 +50,5 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xev";
     maintainers = with lib.maintainers; [ aiyion ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xf/xf86-input-evdev/package.nix b/pkgs/by-name/xf/xf86-input-evdev/package.nix
index da5263391380..501963a53eaf 100644
--- a/pkgs/by-name/xf/xf86-input-evdev/package.nix
+++ b/pkgs/by-name/xf/xf86-input-evdev/package.nix
@@ -69,6 +69,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     pkgConfigModules = [ "xorg-evdev" ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xf/xf86-input-libinput/package.nix b/pkgs/by-name/xf/xf86-input-libinput/package.nix
index 209a1222c5e4..59b23d76cc83 100644
--- a/pkgs/by-name/xf/xf86-input-libinput/package.nix
+++ b/pkgs/by-name/xf/xf86-input-libinput/package.nix
@@ -65,6 +65,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     pkgConfigModules = [ "xorg-libinput" ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xi/xinput/package.nix b/pkgs/by-name/xi/xinput/package.nix
index 11f8e593a8e7..23fa1fc33e2f 100644
--- a/pkgs/by-name/xi/xinput/package.nix
+++ b/pkgs/by-name/xi/xinput/package.nix
@@ -59,6 +59,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xo/xorg-server/package.nix b/pkgs/by-name/xo/xorg-server/package.nix
index 422212c6019b..2716098d017c 100644
--- a/pkgs/by-name/xo/xorg-server/package.nix
+++ b/pkgs/by-name/xo/xorg-server/package.nix
@@ -259,6 +259,5 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     pkgConfigModules = [ "xorg-server" ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xp/xpra-html5/package.nix b/pkgs/by-name/xp/xpra-html5/package.nix
index 3fda3d96c67f..7032834160bb 100644
--- a/pkgs/by-name/xp/xpra-html5/package.nix
+++ b/pkgs/by-name/xp/xpra-html5/package.nix
@@ -37,5 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.mpl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xp/xprop/package.nix b/pkgs/by-name/xp/xprop/package.nix
index da4f2d9fcc55..53524a8d2763 100644
--- a/pkgs/by-name/xp/xprop/package.nix
+++ b/pkgs/by-name/xp/xprop/package.nix
@@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xr/xrandr/package.nix b/pkgs/by-name/xr/xrandr/package.nix
index 94c438a2a7d0..26727f1e0953 100644
--- a/pkgs/by-name/xr/xrandr/package.nix
+++ b/pkgs/by-name/xr/xrandr/package.nix
@@ -61,6 +61,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xr/xrdb/package.nix b/pkgs/by-name/xr/xrdb/package.nix
index a7f18cb57b52..807bfd17fbef 100644
--- a/pkgs/by-name/xr/xrdb/package.nix
+++ b/pkgs/by-name/xr/xrdb/package.nix
@@ -56,6 +56,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xs/xset/package.nix b/pkgs/by-name/xs/xset/package.nix
index 646bf657aaf9..afa4d102f615 100644
--- a/pkgs/by-name/xs/xset/package.nix
+++ b/pkgs/by-name/xs/xset/package.nix
@@ -49,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xs/xsetroot/package.nix b/pkgs/by-name/xs/xsetroot/package.nix
index cf3774fbfe68..0b78956c354b 100644
--- a/pkgs/by-name/xs/xsetroot/package.nix
+++ b/pkgs/by-name/xs/xsetroot/package.nix
@@ -51,6 +51,5 @@ stdenv.mkDerivation (finalAttrs: {
       nick-linux
     ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
index ae5214072325..f1caa1fbfed7 100644
--- a/pkgs/by-name/xw/xwin/package.nix
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -58,5 +58,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       greaka
     ];
     platforms = with lib.platforms; linux ++ darwin ++ windows;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/ze/zeno/package.nix b/pkgs/by-name/ze/zeno/package.nix
index 079e57c0e96d..5cacfe270dc2 100644
--- a/pkgs/by-name/ze/zeno/package.nix
+++ b/pkgs/by-name/ze/zeno/package.nix
@@ -37,5 +37,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "Zeno";
     license = lib.licenses.agpl3Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/by-name/zn/znc/package.nix b/pkgs/by-name/zn/znc/package.nix
index 94c7c837a7b9..5a1c98cb6b6a 100644
--- a/pkgs/by-name/zn/znc/package.nix
+++ b/pkgs/by-name/zn/znc/package.nix
@@ -79,5 +79,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.asl20;
     platforms = lib.platforms.unix;
     pkgConfigModules = [ "znc" ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/data/misc/nixos-artwork/wallpapers.nix b/pkgs/data/misc/nixos-artwork/wallpapers.nix
index 96d8aa1d62a4..31c7203e5ecb 100644
--- a/pkgs/data/misc/nixos-artwork/wallpapers.nix
+++ b/pkgs/data/misc/nixos-artwork/wallpapers.nix
@@ -220,7 +220,7 @@ rec {
     meta.hasNoMaintainersButDependents = true;
   };
 
-  gnome-dark = simple-dark-gray-bottom;
+  gnome-dark = noMaintainersNorDependents simple-dark-gray-bottom;
 
   gradient-grey = mkNixBackground {
     pname = "gradient-grey";
diff --git a/pkgs/development/haskell-modules/hoogle.nix b/pkgs/development/haskell-modules/hoogle.nix
index 51a857b24c49..b0984158e024 100644
--- a/pkgs/development/haskell-modules/hoogle.nix
+++ b/pkgs/development/haskell-modules/hoogle.nix
@@ -145,5 +145,6 @@ buildPackages.stdenv.mkDerivation (finalAttrs: {
     platforms = ghc.meta.platforms;
     hydraPlatforms = with lib.platforms; none;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/interpreters/supercollider/default.nix b/pkgs/development/interpreters/supercollider/default.nix
index 543839fdc331..a61dadb5f49e 100644
--- a/pkgs/development/interpreters/supercollider/default.nix
+++ b/pkgs/development/interpreters/supercollider/default.nix
@@ -121,6 +121,5 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
index 4636c1eb0838..f7d64e60bdd6 100644
--- a/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
+++ b/pkgs/development/interpreters/supercollider/plugins/sc3-plugins.nix
@@ -53,6 +53,5 @@ stdenv.mkDerivation rec {
     ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/libraries/kdsoap/default.nix b/pkgs/development/libraries/kdsoap/default.nix
index 41b7febd5ea1..7752e4e25d01 100644
--- a/pkgs/development/libraries/kdsoap/default.nix
+++ b/pkgs/development/libraries/kdsoap/default.nix
@@ -55,5 +55,6 @@ stdenv.mkDerivation rec {
       lgpl21
     ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/libraries/polkit-qt-1/default.nix b/pkgs/development/libraries/polkit-qt-1/default.nix
index 7fb6b3eb9f1c..ad79f759e7eb 100644
--- a/pkgs/development/libraries/polkit-qt-1/default.nix
+++ b/pkgs/development/libraries/polkit-qt-1/default.nix
@@ -31,5 +31,6 @@ mkDerivation rec {
     description = "Qt wrapper around PolKit";
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
index ff8e966c3210..05e6cd45bb1e 100644
--- a/pkgs/development/libraries/qca/default.nix
+++ b/pkgs/development/libraries/qca/default.nix
@@ -50,5 +50,6 @@ stdenv.mkDerivation rec {
     teams = [ lib.teams.qt-kde ];
     license = lib.licenses.lgpl21Plus;
     platforms = with lib.platforms; unix;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/libraries/science/math/openblas/default.nix b/pkgs/development/libraries/science/math/openblas/default.nix
index 89ad14774c9f..2974e4624dab 100644
--- a/pkgs/development/libraries/science/math/openblas/default.nix
+++ b/pkgs/development/libraries/science/math/openblas/default.nix
@@ -350,5 +350,6 @@ stdenv.mkDerivation (finalAttrs: {
       "cblas"
       "lapack"
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/misc/resholve/python2-modules/configargparse/default.nix b/pkgs/development/misc/resholve/python2-modules/configargparse/default.nix
index b05dee7079c2..5d62eabdaea9 100644
--- a/pkgs/development/misc/resholve/python2-modules/configargparse/default.nix
+++ b/pkgs/development/misc/resholve/python2-modules/configargparse/default.nix
@@ -24,5 +24,6 @@ buildPythonPackage rec {
     description = "Drop-in replacement for argparse";
     homepage = "https://github.com/bw2/ConfigArgParse";
     license = lib.licenses.mit;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/misc/resholve/python2-modules/sedparse/default.nix b/pkgs/development/misc/resholve/python2-modules/sedparse/default.nix
index 3426d25d23a0..5a7ee54c411f 100644
--- a/pkgs/development/misc/resholve/python2-modules/sedparse/default.nix
+++ b/pkgs/development/misc/resholve/python2-modules/sedparse/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage {
     description = "Python port of GNU sed's parser";
     homepage = "https://github.com/aureliojargas/sedparse";
     license = lib.licenses.gpl3Plus;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/misc/resholve/python2-modules/six/default.nix b/pkgs/development/misc/resholve/python2-modules/six/default.nix
index 951c42c107d1..cbb52433b19e 100644
--- a/pkgs/development/misc/resholve/python2-modules/six/default.nix
+++ b/pkgs/development/misc/resholve/python2-modules/six/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Python 2 and 3 compatibility library";
     homepage = "https://pypi.org/project/six/";
     license = lib.licenses.mit;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/misc/resholve/python2-modules/typing/default.nix b/pkgs/development/misc/resholve/python2-modules/typing/default.nix
index d26e5e2da706..77a542cf76a0 100644
--- a/pkgs/development/misc/resholve/python2-modules/typing/default.nix
+++ b/pkgs/development/misc/resholve/python2-modules/typing/default.nix
@@ -20,5 +20,6 @@ buildPythonPackage rec {
     description = "Backport of typing module to Python versions older than 3.5";
     homepage = "https://docs.python.org/3/library/typing.html";
     license = lib.licenses.psfl;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/ocaml-modules/amqp-client/async.nix b/pkgs/development/ocaml-modules/amqp-client/async.nix
index 0bc781de66e4..900e8f451989 100644
--- a/pkgs/development/ocaml-modules/amqp-client/async.nix
+++ b/pkgs/development/ocaml-modules/amqp-client/async.nix
@@ -24,6 +24,7 @@ buildDunePackage {
   ];
 
   meta = amqp-client.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Amqp client library, async version";
   };
 }
diff --git a/pkgs/development/ocaml-modules/amqp-client/default.nix b/pkgs/development/ocaml-modules/amqp-client/default.nix
index 089c006646d1..5959fe9f0ed7 100644
--- a/pkgs/development/ocaml-modules/amqp-client/default.nix
+++ b/pkgs/development/ocaml-modules/amqp-client/default.nix
@@ -35,5 +35,6 @@ buildDunePackage {
       You should install either amqp-client-async or amqp-client-lwt
       for actual client functionality.
     '';
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/ocaml-modules/amqp-client/lwt.nix b/pkgs/development/ocaml-modules/amqp-client/lwt.nix
index 6ddb2683c46e..b456a8fec40e 100644
--- a/pkgs/development/ocaml-modules/amqp-client/lwt.nix
+++ b/pkgs/development/ocaml-modules/amqp-client/lwt.nix
@@ -23,6 +23,7 @@ buildDunePackage {
   doCheck = true;
 
   meta = amqp-client.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Amqp client library, lwt version";
   };
 }
diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
index c335b7e4380e..61eeeadcfb4c 100644
--- a/pkgs/development/ocaml-modules/benchmark/default.nix
+++ b/pkgs/development/ocaml-modules/benchmark/default.nix
@@ -26,5 +26,6 @@ buildDunePackage (finalAttrs: {
     changelog = "https://raw.githubusercontent.com/Chris00/ocaml-benchmark/refs/tags/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.lgpl3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/ocaml-modules/bisect_ppx/default.nix b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
index 7aee95e8f1af..317912137c78 100644
--- a/pkgs/development/ocaml-modules/bisect_ppx/default.nix
+++ b/pkgs/development/ocaml-modules/bisect_ppx/default.nix
@@ -47,5 +47,6 @@ buildDunePackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "bisect-ppx-report";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/ocaml-modules/gluten/async.nix b/pkgs/development/ocaml-modules/gluten/async.nix
index b10c99f2d9a7..964fc7d892c9 100644
--- a/pkgs/development/ocaml-modules/gluten/async.nix
+++ b/pkgs/development/ocaml-modules/gluten/async.nix
@@ -18,6 +18,7 @@ buildDunePackage {
   ];
 
   meta = gluten.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Async support for gluten";
   };
 }
diff --git a/pkgs/development/ocaml-modules/gluten/default.nix b/pkgs/development/ocaml-modules/gluten/default.nix
index a6b31f320fc4..105709f9d798 100644
--- a/pkgs/development/ocaml-modules/gluten/default.nix
+++ b/pkgs/development/ocaml-modules/gluten/default.nix
@@ -29,5 +29,6 @@ buildDunePackage (finalAttrs: {
     license = lib.licenses.bsd3;
     homepage = "https://github.com/anmonteiro/gluten";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/ocaml-modules/gluten/eio.nix b/pkgs/development/ocaml-modules/gluten/eio.nix
index d2c9cafb29e5..b41647beecff 100644
--- a/pkgs/development/ocaml-modules/gluten/eio.nix
+++ b/pkgs/development/ocaml-modules/gluten/eio.nix
@@ -15,5 +15,6 @@ buildDunePackage {
 
   meta = gluten.meta // {
     description = "EIO runtime for gluten";
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/ocaml-modules/gluten/mirage.nix b/pkgs/development/ocaml-modules/gluten/mirage.nix
index 0121c05f28b2..416efd7bdd28 100644
--- a/pkgs/development/ocaml-modules/gluten/mirage.nix
+++ b/pkgs/development/ocaml-modules/gluten/mirage.nix
@@ -19,6 +19,7 @@ buildDunePackage {
   ];
 
   meta = gluten.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Mirage support for gluten";
   };
 }
diff --git a/pkgs/development/ocaml-modules/ipaddr/cstruct.nix b/pkgs/development/ocaml-modules/ipaddr/cstruct.nix
index 0cf9cb91605d..0f1b482c1dc2 100644
--- a/pkgs/development/ocaml-modules/ipaddr/cstruct.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/cstruct.nix
@@ -19,6 +19,7 @@ buildDunePackage {
   doCheck = true;
 
   meta = ipaddr.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Library for manipulation of IP address representations using Cstructs";
   };
 }
diff --git a/pkgs/development/ocaml-modules/ipaddr/default.nix b/pkgs/development/ocaml-modules/ipaddr/default.nix
index 63c49af9eecf..356d5e909557 100644
--- a/pkgs/development/ocaml-modules/ipaddr/default.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/default.nix
@@ -33,5 +33,6 @@ buildDunePackage {
     maintainers = with lib.maintainers; [
       ericbmerritt
     ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/ipaddr/sexp.nix b/pkgs/development/ocaml-modules/ipaddr/sexp.nix
index b03817f6df2d..a07b468f1faf 100644
--- a/pkgs/development/ocaml-modules/ipaddr/sexp.nix
+++ b/pkgs/development/ocaml-modules/ipaddr/sexp.nix
@@ -23,6 +23,7 @@ buildDunePackage {
   doCheck = true;
 
   meta = ipaddr.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Library for manipulation of IP address representations using sexp";
   };
 }
diff --git a/pkgs/development/ocaml-modules/lun/ppx.nix b/pkgs/development/ocaml-modules/lun/ppx.nix
index c3c13af1efd9..a28c62c6bdb0 100644
--- a/pkgs/development/ocaml-modules/lun/ppx.nix
+++ b/pkgs/development/ocaml-modules/lun/ppx.nix
@@ -22,6 +22,7 @@ buildDunePackage {
   doCheck = true;
 
   meta = lun.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Optics with lun package and PPX";
     license = lib.licenses.mit;
   };
diff --git a/pkgs/development/ocaml-modules/macaddr/sexp.nix b/pkgs/development/ocaml-modules/macaddr/sexp.nix
index 86d79dc215d6..41b651ba3de6 100644
--- a/pkgs/development/ocaml-modules/macaddr/sexp.nix
+++ b/pkgs/development/ocaml-modules/macaddr/sexp.nix
@@ -22,6 +22,7 @@ buildDunePackage {
   doCheck = true;
 
   meta = macaddr.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Library for manipulation of MAC address representations using sexp";
   };
 }
diff --git a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
index 2c30727e881b..f5268b580317 100644
--- a/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
+++ b/pkgs/development/ocaml-modules/ocaml-gettext/camomile.nix
@@ -19,6 +19,7 @@ buildDunePackage {
   checkInputs = [ ounit2 ];
 
   meta = (removeAttrs ocaml_gettext.meta [ "mainProgram" ]) // {
+    hasNoMaintainersButDependents = false;
     description = "Internationalization library using camomile (i18n)";
   };
 
diff --git a/pkgs/development/ocaml-modules/odoc-parser/default.nix b/pkgs/development/ocaml-modules/odoc-parser/default.nix
index fb1554719b47..2f5c5ee68c89 100644
--- a/pkgs/development/ocaml-modules/odoc-parser/default.nix
+++ b/pkgs/development/ocaml-modules/odoc-parser/default.nix
@@ -68,5 +68,6 @@ lib.throwIf (param ? max_version && lib.versionAtLeast ocaml.version param.max_v
       maintainers = [ ];
       homepage = "https://github.com/ocaml-doc/odoc-parser";
       changelog = "https://github.com/ocaml-doc/odoc-parser/raw/${version}/CHANGES.md";
+      hasNoMaintainersButDependents = true;
     };
   }
diff --git a/pkgs/development/ocaml-modules/opam-client/default.nix b/pkgs/development/ocaml-modules/opam-client/default.nix
index 9840c87c2894..8c3daa8a6581 100644
--- a/pkgs/development/ocaml-modules/opam-client/default.nix
+++ b/pkgs/development/ocaml-modules/opam-client/default.nix
@@ -29,5 +29,6 @@ buildDunePackage {
   meta = opam.meta // {
     description = "Actions on the opam root, switches, installations, and front-end";
     maintainers = with lib.maintainers; [ stepbrobd ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/opam-core/default.nix b/pkgs/development/ocaml-modules/opam-core/default.nix
index 02a2864b6c37..5feed385eb93 100644
--- a/pkgs/development/ocaml-modules/opam-core/default.nix
+++ b/pkgs/development/ocaml-modules/opam-core/default.nix
@@ -35,5 +35,6 @@ buildDunePackage {
   meta = opam.meta // {
     description = "Small standard library extensions, and generic system interaction modules used by opam";
     maintainers = with lib.maintainers; [ sternenseemann ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/opam-format/default.nix b/pkgs/development/ocaml-modules/opam-format/default.nix
index 63c83949e9f2..afd0d5c515dd 100644
--- a/pkgs/development/ocaml-modules/opam-format/default.nix
+++ b/pkgs/development/ocaml-modules/opam-format/default.nix
@@ -22,5 +22,6 @@ buildDunePackage {
   meta = opam-core.meta // {
     description = "Definition of opam datastructures and its file interface";
     maintainers = with lib.maintainers; [ sternenseemann ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/opam-repository/default.nix b/pkgs/development/ocaml-modules/opam-repository/default.nix
index ac6a63869093..b2a24f958833 100644
--- a/pkgs/development/ocaml-modules/opam-repository/default.nix
+++ b/pkgs/development/ocaml-modules/opam-repository/default.nix
@@ -26,5 +26,6 @@ buildDunePackage {
   meta = opam-format.meta // {
     description = "OPAM repository and remote sources handling, including curl/wget, rsync, git, mercurial, darcs backends";
     maintainers = with lib.maintainers; [ sternenseemann ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/opam-solver/default.nix b/pkgs/development/ocaml-modules/opam-solver/default.nix
index 8dd328cda640..cf253f2f1966 100644
--- a/pkgs/development/ocaml-modules/opam-solver/default.nix
+++ b/pkgs/development/ocaml-modules/opam-solver/default.nix
@@ -31,5 +31,6 @@ buildDunePackage {
   meta = opam.meta // {
     description = "This library is based on the Cudf and Dose libraries, and handles calls to the external solver from opam";
     maintainers = with lib.maintainers; [ stepbrobd ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/opam-state/default.nix b/pkgs/development/ocaml-modules/opam-state/default.nix
index a2ff0249b652..7f3330e6942f 100644
--- a/pkgs/development/ocaml-modules/opam-state/default.nix
+++ b/pkgs/development/ocaml-modules/opam-state/default.nix
@@ -23,5 +23,6 @@ buildDunePackage {
   meta = opam.meta // {
     description = "OPAM development library handling the ~/.opam hierarchy, repository and switch states";
     maintainers = with lib.maintainers; [ sternenseemann ];
+    hasNoMaintainersButDependents = false;
   };
 }
diff --git a/pkgs/development/ocaml-modules/redis/lwt.nix b/pkgs/development/ocaml-modules/redis/lwt.nix
index b4d019d91cb7..65ae1f6c8cc4 100644
--- a/pkgs/development/ocaml-modules/redis/lwt.nix
+++ b/pkgs/development/ocaml-modules/redis/lwt.nix
@@ -14,6 +14,7 @@ buildDunePackage {
   ];
 
   meta = redis.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Redis client (Lwt interface)";
   };
 }
diff --git a/pkgs/development/python-modules/argparse-addons/default.nix b/pkgs/development/python-modules/argparse-addons/default.nix
index cca5718296d2..483fbc227856 100644
--- a/pkgs/development/python-modules/argparse-addons/default.nix
+++ b/pkgs/development/python-modules/argparse-addons/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index 16b2dde6ad3e..94b4261625f6 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -85,5 +85,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/usnistgov/atomman/blob/${finalAttrs.src.tag}/UPDATES.rst";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
index 746fae309ab9..a05a52de665c 100644
--- a/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-domainregistration/default.nix
@@ -43,5 +43,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://pypi.org/project/azure-mgmt-domainregistration";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/bbox/default.nix b/pkgs/development/python-modules/bbox/default.nix
index dd561e53ee69..c938200931ff 100644
--- a/pkgs/development/python-modules/bbox/default.nix
+++ b/pkgs/development/python-modules/bbox/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage {
     homepage = "https://github.com/varunagrawal/bbox";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/bincopy/default.nix b/pkgs/development/python-modules/bincopy/default.nix
index 3c9cff55daa6..bba30801ea9a 100644
--- a/pkgs/development/python-modules/bincopy/default.nix
+++ b/pkgs/development/python-modules/bincopy/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/bubop/default.nix b/pkgs/development/python-modules/bubop/default.nix
index 6bd05f10c73b..54314aac23fd 100644
--- a/pkgs/development/python-modules/bubop/default.nix
+++ b/pkgs/development/python-modules/bubop/default.nix
@@ -48,5 +48,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/bergercookie/bubop/blob/${src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/cartopy/default.nix b/pkgs/development/python-modules/cartopy/default.nix
index 9970db2f5813..7025945d5f02 100644
--- a/pkgs/development/python-modules/cartopy/default.nix
+++ b/pkgs/development/python-modules/cartopy/default.nix
@@ -109,6 +109,5 @@ buildPythonPackage (finalAttrs: {
     maintainers = [ ];
     teams = [ lib.teams.geospatial ];
     mainProgram = "feature_download";
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
index 8690df293e68..fa4d0d9b55d9 100644
--- a/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
+++ b/pkgs/development/python-modules/certbot-dns-cloudflare/default.nix
@@ -33,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   meta = certbot.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Cloudflare DNS Authenticator plugin for Certbot";
   };
 }
diff --git a/pkgs/development/python-modules/cmsis-pack-manager/default.nix b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
index 5d33a3f072a0..a45201d4c3ad 100644
--- a/pkgs/development/python-modules/cmsis-pack-manager/default.nix
+++ b/pkgs/development/python-modules/cmsis-pack-manager/default.nix
@@ -69,5 +69,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/distlib/default.nix b/pkgs/development/python-modules/distlib/default.nix
index 87d8afa57eb9..0c884a7920b7 100644
--- a/pkgs/development/python-modules/distlib/default.nix
+++ b/pkgs/development/python-modules/distlib/default.nix
@@ -41,5 +41,6 @@ buildPythonPackage rec {
     homepage = "https://distlib.readthedocs.io";
     license = lib.licenses.psfl;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/easydict/default.nix b/pkgs/development/python-modules/easydict/default.nix
index d8362deed24a..a33192a9cbbd 100644
--- a/pkgs/development/python-modules/easydict/default.nix
+++ b/pkgs/development/python-modules/easydict/default.nix
@@ -28,6 +28,5 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/makinacorpus/easydict";
     changelog = "https://github.com/makinacorpus/easydict/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl3;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/gradient-statsd/default.nix b/pkgs/development/python-modules/gradient-statsd/default.nix
index aea60805ffd2..e018d5ca0d58 100644
--- a/pkgs/development/python-modules/gradient-statsd/default.nix
+++ b/pkgs/development/python-modules/gradient-statsd/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/hexdump/default.nix b/pkgs/development/python-modules/hexdump/default.nix
index 12e8c92b5a89..2836fb3b7048 100644
--- a/pkgs/development/python-modules/hexdump/default.nix
+++ b/pkgs/development/python-modules/hexdump/default.nix
@@ -35,5 +35,6 @@ buildPythonPackage rec {
     license = lib.licenses.publicDomain;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/hsh/default.nix b/pkgs/development/python-modules/hsh/default.nix
index 6498374e17fb..fa0875d2b848 100644
--- a/pkgs/development/python-modules/hsh/default.nix
+++ b/pkgs/development/python-modules/hsh/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/chrissimpkins/hsh/releases";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/iisignature/default.nix b/pkgs/development/python-modules/iisignature/default.nix
index 4fc68000f160..607836d73978 100644
--- a/pkgs/development/python-modules/iisignature/default.nix
+++ b/pkgs/development/python-modules/iisignature/default.nix
@@ -34,6 +34,5 @@ buildPythonPackage rec {
     homepage = "https://pypi.org/project/iisignature";
     license = lib.licenses.mit;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/jupyter-server-mathjax/default.nix b/pkgs/development/python-modules/jupyter-server-mathjax/default.nix
index f2ff24fa18f8..bac60f6b7fc4 100644
--- a/pkgs/development/python-modules/jupyter-server-mathjax/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-mathjax/default.nix
@@ -41,6 +41,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/jupyter-server/jupyter_server_mathjax";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/libear/default.nix b/pkgs/development/python-modules/libear/default.nix
index 1e721038604c..d52acbd28f99 100644
--- a/pkgs/development/python-modules/libear/default.nix
+++ b/pkgs/development/python-modules/libear/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage rec {
       llvm-exception
     ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
index 70368985a4f2..5c206495885e 100644
--- a/pkgs/development/python-modules/libsavitar/default.nix
+++ b/pkgs/development/python-modules/libsavitar/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.unix;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/libscanbuild/default.nix b/pkgs/development/python-modules/libscanbuild/default.nix
index 447b39fc0b92..004f8bd1222c 100644
--- a/pkgs/development/python-modules/libscanbuild/default.nix
+++ b/pkgs/development/python-modules/libscanbuild/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage rec {
       llvm-exception
     ];
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/libusbsio/default.nix b/pkgs/development/python-modules/libusbsio/default.nix
index c7a4c7aab7f0..15bef9f0d753 100644
--- a/pkgs/development/python-modules/libusbsio/default.nix
+++ b/pkgs/development/python-modules/libusbsio/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/luigi/default.nix b/pkgs/development/python-modules/luigi/default.nix
index 9dbb19fe1ab9..6ba8b90c1031 100644
--- a/pkgs/development/python-modules/luigi/default.nix
+++ b/pkgs/development/python-modules/luigi/default.nix
@@ -59,5 +59,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/spotify/luigi";
     changelog = "https://github.com/spotify/luigi/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/masky/default.nix b/pkgs/development/python-modules/masky/default.nix
index 289479f398e3..e184c916e0d4 100644
--- a/pkgs/development/python-modules/masky/default.nix
+++ b/pkgs/development/python-modules/masky/default.nix
@@ -44,5 +44,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/Z4kSec/Masky/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
index 1cc01a040c0e..ef18cf3d6057 100644
--- a/pkgs/development/python-modules/mouseinfo/default.nix
+++ b/pkgs/development/python-modules/mouseinfo/default.nix
@@ -38,5 +38,6 @@ buildPythonPackage {
     homepage = "https://github.com/asweigart/mouseinfo";
     license = lib.licenses.gpl3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/mypy-protobuf/default.nix b/pkgs/development/python-modules/mypy-protobuf/default.nix
index 7ece1df6d482..6e8964fc3914 100644
--- a/pkgs/development/python-modules/mypy-protobuf/default.nix
+++ b/pkgs/development/python-modules/mypy-protobuf/default.nix
@@ -51,5 +51,6 @@ buildPythonPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "protoc-gen-mypy";
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/naked/default.nix b/pkgs/development/python-modules/naked/default.nix
index 6d2e807c3055..115bfde6654d 100644
--- a/pkgs/development/python-modules/naked/default.nix
+++ b/pkgs/development/python-modules/naked/default.nix
@@ -110,5 +110,6 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/chrissimpkins/naked/tags";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/netdata-pandas/default.nix b/pkgs/development/python-modules/netdata-pandas/default.nix
index 14dab915f6d5..efa6e77c8d72 100644
--- a/pkgs/development/python-modules/netdata-pandas/default.nix
+++ b/pkgs/development/python-modules/netdata-pandas/default.nix
@@ -46,5 +46,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/netdata/netdata-pandas";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/nkdfu/default.nix b/pkgs/development/python-modules/nkdfu/default.nix
index 29756a2d6e86..2edf6901afe8 100644
--- a/pkgs/development/python-modules/nkdfu/default.nix
+++ b/pkgs/development/python-modules/nkdfu/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Nitrokey/nkdfu";
     license = lib.licenses.gpl2Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/numpy-stl/default.nix b/pkgs/development/python-modules/numpy-stl/default.nix
index 3ed103898f0b..7c49aabe68d3 100644
--- a/pkgs/development/python-modules/numpy-stl/default.nix
+++ b/pkgs/development/python-modules/numpy-stl/default.nix
@@ -39,6 +39,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/wolph/numpy-stl/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyautogui/default.nix b/pkgs/development/python-modules/pyautogui/default.nix
index 950964726973..fd2ecef7f60f 100644
--- a/pkgs/development/python-modules/pyautogui/default.nix
+++ b/pkgs/development/python-modules/pyautogui/default.nix
@@ -63,5 +63,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/asweigart/pyautogui/blob/${finalAttrs.src.rev}/CHANGES.txt";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/pygetwindow/default.nix b/pkgs/development/python-modules/pygetwindow/default.nix
index c9519b858ece..7a5859f94f3a 100644
--- a/pkgs/development/python-modules/pygetwindow/default.nix
+++ b/pkgs/development/python-modules/pygetwindow/default.nix
@@ -26,5 +26,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/asweigart/PyGetWindow";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyocd/default.nix b/pkgs/development/python-modules/pyocd/default.nix
index 621e520b0862..67b5f6fe94d6 100644
--- a/pkgs/development/python-modules/pyocd/default.nix
+++ b/pkgs/development/python-modules/pyocd/default.nix
@@ -83,5 +83,6 @@ buildPythonPackage rec {
     license = lib.licenses.asl20;
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pypemicro/default.nix b/pkgs/development/python-modules/pypemicro/default.nix
index 33abb30743f2..72028bd8e209 100644
--- a/pkgs/development/python-modules/pypemicro/default.nix
+++ b/pkgs/development/python-modules/pypemicro/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     ]; # it includes shared libraries for which no license is available (https://github.com/NXPmicro/pypemicro/issues/10)
     maintainers = [
     ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyquaternion/default.nix b/pkgs/development/python-modules/pyquaternion/default.nix
index c5e3680e3574..4b4bc896a522 100644
--- a/pkgs/development/python-modules/pyquaternion/default.nix
+++ b/pkgs/development/python-modules/pyquaternion/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     homepage = "http://kieranwynn.github.io/pyquaternion/";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyrect/default.nix b/pkgs/development/python-modules/pyrect/default.nix
index 251e5e1116cc..da22ddc2beca 100644
--- a/pkgs/development/python-modules/pyrect/default.nix
+++ b/pkgs/development/python-modules/pyrect/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/asweigart/pyrect";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyscreeze/default.nix b/pkgs/development/python-modules/pyscreeze/default.nix
index 9d09cdacfb8d..cd231625ea94 100644
--- a/pkgs/development/python-modules/pyscreeze/default.nix
+++ b/pkgs/development/python-modules/pyscreeze/default.nix
@@ -39,5 +39,6 @@ buildPythonPackage {
     homepage = "https://github.com/asweigart/pyscreeze";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pyside2-tools/default.nix b/pkgs/development/python-modules/pyside2-tools/default.nix
index 7e2bb0b01a80..79eb5fb32849 100644
--- a/pkgs/development/python-modules/pyside2-tools/default.nix
+++ b/pkgs/development/python-modules/pyside2-tools/default.nix
@@ -68,6 +68,5 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     homepage = "https://wiki.qt.io/Qt_for_Python";
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/python-dbusmock/default.nix b/pkgs/development/python-modules/python-dbusmock/default.nix
index b762e37ed1ea..750dd50972b3 100644
--- a/pkgs/development/python-modules/python-dbusmock/default.nix
+++ b/pkgs/development/python-modules/python-dbusmock/default.nix
@@ -75,5 +75,6 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/pytweening/default.nix b/pkgs/development/python-modules/pytweening/default.nix
index 9b5059a5b9c5..8cc0c67dd56a 100644
--- a/pkgs/development/python-modules/pytweening/default.nix
+++ b/pkgs/development/python-modules/pytweening/default.nix
@@ -34,5 +34,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/asweigart/pytweening";
     license = lib.licenses.bsd3;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/pyudev/default.nix b/pkgs/development/python-modules/pyudev/default.nix
index 2f19c2cb1df5..2394a39adb34 100644
--- a/pkgs/development/python-modules/pyudev/default.nix
+++ b/pkgs/development/python-modules/pyudev/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/pyudev/pyudev/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/qasync/default.nix b/pkgs/development/python-modules/qasync/default.nix
index f1253c5cbf6e..5adb291ec2ca 100644
--- a/pkgs/development/python-modules/qasync/default.nix
+++ b/pkgs/development/python-modules/qasync/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/CabbageDevelopment/qasync/releases/tag/v${version}";
     license = lib.licenses.bsd2;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/requests-ntlm/default.nix b/pkgs/development/python-modules/requests-ntlm/default.nix
index a9c9efe428da..c7bc7824d348 100644
--- a/pkgs/development/python-modules/requests-ntlm/default.nix
+++ b/pkgs/development/python-modules/requests-ntlm/default.nix
@@ -40,5 +40,6 @@ buildPythonPackage rec {
     license = lib.licenses.isc;
     maintainers = [ ];
     platforms = lib.platforms.all;
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
index 9b3b3a068b62..7aa286fc3f99 100644
--- a/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-cousteau/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/RIPE-NCC/ripe-atlas-cousteau/blob/v${version}/CHANGES.rst";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
index 23730a041a47..1bef42f1aec8 100644
--- a/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
+++ b/pkgs/development/python-modules/ripe-atlas-sagan/default.nix
@@ -47,5 +47,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/RIPE-NCC/ripe-atlas-sagan";
     license = lib.licenses.gpl3Only;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/rustworkx/default.nix b/pkgs/development/python-modules/rustworkx/default.nix
index 5b34b5b4ce7a..3a11038718ce 100644
--- a/pkgs/development/python-modules/rustworkx/default.nix
+++ b/pkgs/development/python-modules/rustworkx/default.nix
@@ -86,5 +86,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/Qiskit/rustworkx/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/snitun/default.nix b/pkgs/development/python-modules/snitun/default.nix
index 8a067245a756..b18c6b3dbe4a 100644
--- a/pkgs/development/python-modules/snitun/default.nix
+++ b/pkgs/development/python-modules/snitun/default.nix
@@ -67,6 +67,5 @@ buildPythonPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ Scriptkiddi ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
index ea30fa2e928d..58107014d36c 100644
--- a/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-spelling/default.nix
@@ -45,5 +45,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/sphinx-contrib/spelling/blob/${src.tag}/docs/source/history.rst";
     license = lib.licenses.bsd2;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index a1abe3a2de9e..74e63dd6c62b 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -161,5 +161,6 @@ buildPythonPackage (finalAttrs: {
     maintainers = [
     ];
     mainProgram = "spsdk";
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
index 5f85d68921eb..172e1f352658 100644
--- a/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-i18n/default.nix
@@ -51,6 +51,5 @@ buildPythonPackage rec {
     license = lib.licenses.bsd3;
     # sqlalchemy.exc.InvalidRequestError: The 'sqlalchemy.orm.mapper()' function is removed as of SQLAlchemy 2.0.
     broken = lib.versionAtLeast sqlalchemy.version "2";
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
index 40cab25c159d..ef11ee6a5a57 100644
--- a/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-jsonfield/default.nix
@@ -48,5 +48,6 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/penguinolog/sqlalchemy_jsonfield/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/svglib/default.nix b/pkgs/development/python-modules/svglib/default.nix
index 0c48b426b9d2..49602f3c3990 100644
--- a/pkgs/development/python-modules/svglib/default.nix
+++ b/pkgs/development/python-modules/svglib/default.nix
@@ -50,5 +50,6 @@ buildPythonPackage rec {
     license = lib.licenses.lgpl3Only;
     maintainers = [ ];
     mainProgram = "svg2pdf";
+    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/development/python-modules/tinyobjloader-py/default.nix b/pkgs/development/python-modules/tinyobjloader-py/default.nix
index 6be11a91b581..ef2aa02aa9d3 100644
--- a/pkgs/development/python-modules/tinyobjloader-py/default.nix
+++ b/pkgs/development/python-modules/tinyobjloader-py/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage {
   pythonImportsCheck = [ "tinyobjloader" ];
 
   meta = tinyobjloader.meta // {
+    hasNoMaintainersButDependents = false;
     description = "Python wrapper for the C++ wavefront .obj loader tinyobjloader";
   };
 }
diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 1d6f59bbd65f..1c03619fc4e3 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -56,6 +56,5 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://tqdm.github.io/releases/";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ miniharinn ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/uefi-firmware/default.nix b/pkgs/development/python-modules/uefi-firmware/default.nix
index 461cf50fb2d0..2e93332a7efb 100644
--- a/pkgs/development/python-modules/uefi-firmware/default.nix
+++ b/pkgs/development/python-modules/uefi-firmware/default.nix
@@ -40,6 +40,5 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "uefi-firmware-parser";
     maintainers = [ lib.maintainers.elliotberman ];
     platforms = lib.platforms.unix;
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/yacs/default.nix b/pkgs/development/python-modules/yacs/default.nix
index 31ef541bc98b..7f9023cfdcd8 100644
--- a/pkgs/development/python-modules/yacs/default.nix
+++ b/pkgs/development/python-modules/yacs/default.nix
@@ -33,5 +33,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/rbgirshick/yacs";
     license = lib.licenses.asl20;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
index ae7bdd372bf4..9368ad14a185 100644
--- a/pkgs/development/python-modules/yamllint/default.nix
+++ b/pkgs/development/python-modules/yamllint/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/adrienverge/yamllint/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.gpl3Plus;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     mainProgram = "yamllint";
   };
 }
diff --git a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
index a93c5e93c4e3..23d0feeed542 100644
--- a/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
+++ b/pkgs/development/rocm-modules/rocprofiler-sdk/default.nix
@@ -222,5 +222,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     teams = [ lib.teams.rocm ];
     platforms = lib.platforms.linux;
+    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/development/tools/haskell/vaultenv/default.nix b/pkgs/development/tools/haskell/vaultenv/default.nix
index 16448792c3d4..3bfa45f62d6f 100644
--- a/pkgs/development/tools/haskell/vaultenv/default.nix
+++ b/pkgs/development/tools/haskell/vaultenv/default.nix
@@ -88,4 +88,5 @@ mkDerivation rec {
   license = lib.licenses.bsd3;
   maintainers = [
   ];
+  hasNoMaintainersButDependents = true;
 }
diff --git a/pkgs/development/tools/ocaml/findlib/default.nix b/pkgs/development/tools/ocaml/findlib/default.nix
index b7888b3d4b29..303c4a668016 100644
--- a/pkgs/development/tools/ocaml/findlib/default.nix
+++ b/pkgs/development/tools/ocaml/findlib/default.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation rec {
     homepage = "http://projects.camlcity.org/projects/findlib.html";
     license = lib.licenses.mit;
     maintainers = [ ];
+    hasNoMaintainersButDependents = true;
     mainProgram = "ocamlfind";
     platforms = ocaml.meta.platforms or [ ];
   };
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
index aa757149eb23..56629cb84f44 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-anthy/default.nix
@@ -55,6 +55,5 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 })
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
index 6ccabef6675a..2e513e3099ea 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-bamboo/default.nix
@@ -45,6 +45,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
index 4dcfc8e0e307..d90690304126 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-cangjie/default.nix
@@ -78,6 +78,5 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
index 7c8c786a2170..52f508fbe7cc 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-hangul/default.nix
@@ -61,6 +61,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     maintainers = [ ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix
index 39dcf8ce3964..bd3c0206da60 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-libthai/default.nix
@@ -32,6 +32,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.unix;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
index 5b418421a776..f01ff04b766a 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-m17n/default.nix
@@ -53,6 +53,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     maintainers = [ ];
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
index ddeebc218b7e..2d8751d25522 100644
--- a/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
+++ b/pkgs/tools/inputmethods/ibus-engines/ibus-typing-booster/default.nix
@@ -59,6 +59,5 @@ stdenv.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     isIbusEngine = true;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/tools/misc/gams/default.nix b/pkgs/tools/misc/gams/default.nix
index fe677ea2ea63..9c4c9f976d2f 100644
--- a/pkgs/tools/misc/gams/default.nix
+++ b/pkgs/tools/misc/gams/default.nix
@@ -56,6 +56,5 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     maintainers = [ lib.maintainers.Scriptkiddi ];
     platforms = lib.platforms.linux;
-    hasNoMaintainersButDependents = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 94aef5a8c389..a2a8cb9f26bf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1006,7 +1006,9 @@ with pkgs;
 
   kanata-with-cmd = kanata.override { withCmd = true; };
 
-  linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
+  linux-router-without-wifi = noMaintainersNorDependents (
+    linux-router.override { useWifiDependencies = false; }
+  );
 
   mkosi-full = mkosi.override { withQemu = true; };
 
@@ -1119,7 +1121,7 @@ with pkgs;
         forceWayland = false;
       };
     in
-    ppsspp.override argset;
+    noMaintainersNorDependents (ppsspp.override argset);
 
   ppsspp-sdl-wayland =
     let
@@ -1129,7 +1131,7 @@ with pkgs;
         forceWayland = true;
       };
     in
-    ppsspp.override argset;
+    noMaintainersNorDependents (ppsspp.override argset);
 
   ppsspp-qt =
     let
@@ -1139,7 +1141,7 @@ with pkgs;
         forceWayland = false;
       };
     in
-    ppsspp.override argset;
+    noMaintainersNorDependents (ppsspp.override argset);
 
   py65 = with python3.pkgs; toPythonApplication py65;
 
@@ -1286,7 +1288,7 @@ with pkgs;
           hasNoMaintainersButDependents = true;
         };
       });
-  bucklespring = bucklespring-x11;
+  bucklespring = noMaintainersNorDependents bucklespring-x11;
 
   buildbotPackages = recurseIntoAttrs (
     callPackage ../development/tools/continuous-integration/buildbot { }
@@ -1317,7 +1319,7 @@ with pkgs;
 
   dkimpy = with python3Packages; toPythonApplication dkimpy;
 
-  libfx2 = with python3Packages; toPythonApplication fx2;
+  libfx2 = with python3Packages; noMaintainersNorDependents (toPythonApplication fx2);
 
   foxdot = with python3Packages; toPythonApplication foxdot;
 
@@ -1626,7 +1628,7 @@ with pkgs;
 
   roundcubePlugins = recurseIntoAttrs (callPackage ../by-name/ro/roundcube/plugins { });
 
-  xmlsort = perlPackages.XMLFilterSort;
+  xmlsort = noMaintainersNorDependents perlPackages.XMLFilterSort;
 
   asciidoc-full = asciidoc.override {
     enableStandardFeatures = true;
@@ -1653,15 +1655,17 @@ with pkgs;
 
   colord-gtk4 = colord-gtk.override { withGtk4 = true; };
 
-  connmanFull = connman.override {
-    # TODO: Why is this in `connmanFull` and not the default build? See TODO in
-    # nixos/modules/services/networking/connman.nix (near the assertions)
-    enableNetworkManagerCompatibility = true;
-    enableHh2serialGps = true;
-    enableL2tp = true;
-    enableIospm = true;
-    enableTist = true;
-  };
+  connmanFull = noMaintainersNorDependents (
+    connman.override {
+      # TODO: Why is this in `connmanFull` and not the default build? See TODO in
+      # nixos/modules/services/networking/connman.nix (near the assertions)
+      enableNetworkManagerCompatibility = true;
+      enableHh2serialGps = true;
+      enableL2tp = true;
+      enableIospm = true;
+      enableTist = true;
+    }
+  );
 
   connmanMinimal = connman.override {
     # enableDatafiles = false; # If disabled, configuration and data files are not installed
@@ -1696,48 +1700,59 @@ with pkgs;
 
   skkDictionaries = recurseIntoAttrs (callPackages ../tools/inputmethods/skk/skk-dicts { });
 
-  ibus-engines = recurseIntoAttrs {
-    anthy = callPackage ../tools/inputmethods/ibus-engines/ibus-anthy { };
+  ibus-engines = recurseIntoAttrs (
+    lib.mapAttrs
+      (
+        name: value:
+        value.overrideAttrs (old: {
+          meta = old.meta // {
+            requiresMaintainers = false;
+          };
+        })
+      )
+      {
+        anthy = callPackage ../tools/inputmethods/ibus-engines/ibus-anthy { };
 
-    bamboo = callPackage ../tools/inputmethods/ibus-engines/ibus-bamboo { };
+        bamboo = callPackage ../tools/inputmethods/ibus-engines/ibus-bamboo { };
 
-    cangjie = callPackage ../tools/inputmethods/ibus-engines/ibus-cangjie { };
+        cangjie = callPackage ../tools/inputmethods/ibus-engines/ibus-cangjie { };
 
-    chewing = callPackage ../tools/inputmethods/ibus-engines/ibus-chewing { };
+        chewing = callPackage ../tools/inputmethods/ibus-engines/ibus-chewing { };
 
-    hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
+        hangul = callPackage ../tools/inputmethods/ibus-engines/ibus-hangul { };
 
-    libpinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-libpinyin { };
+        libpinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-libpinyin { };
 
-    libthai = callPackage ../tools/inputmethods/ibus-engines/ibus-libthai { };
+        libthai = callPackage ../tools/inputmethods/ibus-engines/ibus-libthai { };
 
-    m17n = callPackage ../tools/inputmethods/ibus-engines/ibus-m17n { };
+        m17n = callPackage ../tools/inputmethods/ibus-engines/ibus-m17n { };
 
-    mozc = ibus-mozc;
-    mozc-ut = ibus-mozc.override { mozc = mozc-ut; };
+        mozc = ibus-mozc;
+        mozc-ut = ibus-mozc.override { mozc = mozc-ut; };
 
-    pinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-pinyin { };
+        pinyin = callPackage ../tools/inputmethods/ibus-engines/ibus-pinyin { };
 
-    rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
+        rime = callPackage ../tools/inputmethods/ibus-engines/ibus-rime { };
 
-    table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
+        table = callPackage ../tools/inputmethods/ibus-engines/ibus-table { };
 
-    table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
-      ibus-table = ibus-engines.table;
-    };
+        table-chinese = callPackage ../tools/inputmethods/ibus-engines/ibus-table-chinese {
+          ibus-table = ibus-engines.table;
+        };
 
-    table-others = callPackage ../tools/inputmethods/ibus-engines/ibus-table-others {
-      ibus-table = ibus-engines.table;
-    };
+        table-others = callPackage ../tools/inputmethods/ibus-engines/ibus-table-others {
+          ibus-table = ibus-engines.table;
+        };
 
-    uniemoji = callPackage ../tools/inputmethods/ibus-engines/ibus-uniemoji { };
+        uniemoji = callPackage ../tools/inputmethods/ibus-engines/ibus-uniemoji { };
 
-    typing-booster-unwrapped = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster { };
+        typing-booster-unwrapped = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster { };
 
-    typing-booster = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix {
-      typing-booster = ibus-engines.typing-booster-unwrapped;
-    };
-  };
+        typing-booster = callPackage ../tools/inputmethods/ibus-engines/ibus-typing-booster/wrapper.nix {
+          typing-booster = ibus-engines.typing-booster-unwrapped;
+        };
+      }
+  );
 
   interception-tools-plugins = recurseIntoAttrs {
     caps2esc = callPackage ../by-name/in/interception-tools/caps2esc.nix { };
@@ -1881,11 +1896,13 @@ with pkgs;
 
   expect = tcl8Packages.expect_5;
 
-  fabric = with python3Packages; toPythonApplication fabric;
+  fabric = with python3Packages; noMaintainersNorDependents (toPythonApplication fabric);
 
-  bsd-fingerd = bsd-finger.override {
-    buildProduct = "daemon";
-  };
+  bsd-fingerd = noMaintainersNorDependents (
+    bsd-finger.override {
+      buildProduct = "daemon";
+    }
+  );
 
   ferdium = callPackage ../applications/networking/instant-messengers/ferdium {
     mkFranzDerivation = callPackage ../applications/networking/instant-messengers/franz/generic.nix { };
@@ -1973,7 +1990,7 @@ with pkgs;
 
   google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
 
-  gparted-full = gparted.override { withAllTools = true; };
+  gparted-full = noMaintainersNorDependents (gparted.override { withAllTools = true; });
 
   gdown = with python3Packages; toPythonApplication gdown;
 
@@ -2127,7 +2144,7 @@ with pkgs;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
 
-  mhonarc = perlPackages.MHonArc;
+  mhonarc = noMaintainersNorDependents perlPackages.MHonArc;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
@@ -2216,11 +2233,13 @@ with pkgs;
 
   mcstatus = with python3Packages; toPythonApplication mcstatus;
 
-  miniupnpd-nftables = miniupnpd.override { firewall = "nftables"; };
+  miniupnpd-nftables = noMaintainersNorDependents (miniupnpd.override { firewall = "nftables"; });
 
-  mjpegtoolsFull = mjpegtools.override {
-    withMinimal = false;
-  };
+  mjpegtoolsFull = noMaintainersNorDependents (
+    mjpegtools.override {
+      withMinimal = false;
+    }
+  );
 
   molecule = with python3Packages; toPythonApplication molecule;
 
@@ -2487,10 +2506,12 @@ with pkgs;
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.sphinx;
   });
 
-  rtmpdump_gnutls = rtmpdump.override {
-    gnutlsSupport = true;
-    opensslSupport = false;
-  };
+  rtmpdump_gnutls = noMaintainersNorDependents (
+    rtmpdump.override {
+      gnutlsSupport = true;
+      opensslSupport = false;
+    }
+  );
 
   recoll-nox = recoll.override { withGui = false; };
 
@@ -2595,11 +2616,11 @@ with pkgs;
     withPlymouth = true;
   };
 
-  trackma-curses = trackma.override { withCurses = true; };
+  trackma-curses = noMaintainersNorDependents (trackma.override { withCurses = true; });
 
-  trackma-gtk = trackma.override { withGTK = true; };
+  trackma-gtk = noMaintainersNorDependents (trackma.override { withGTK = true; });
 
-  trackma-qt = trackma.override { withQT = true; };
+  trackma-qt = noMaintainersNorDependents (trackma.override { withQT = true; });
 
   trezorctl =
     with python3Packages;
@@ -4610,16 +4631,20 @@ with pkgs;
     isMinimalBuild = true;
   };
 
-  cmakeCurses = cmake.override {
-    uiToolkits = [ "ncurses" ];
-  };
+  cmakeCurses = noMaintainersNorDependents (
+    cmake.override {
+      uiToolkits = [ "ncurses" ];
+    }
+  );
 
-  cmakeWithGui = cmake.override {
-    uiToolkits = [
-      "ncurses"
-      "qt5"
-    ];
-  };
+  cmakeWithGui = noMaintainersNorDependents (
+    cmake.override {
+      uiToolkits = [
+        "ncurses"
+        "qt5"
+      ];
+    }
+  );
 
   credstash = with python3Packages; toPythonApplication credstash;
 
@@ -4693,7 +4718,7 @@ with pkgs;
 
   dot2tex = with python3.pkgs; toPythonApplication dot2tex;
 
-  doxygen_gui = lowPrio (doxygen.override { withGui = true; });
+  doxygen_gui = lowPrio (noMaintainersNorDependents (doxygen.override { withGui = true; }));
 
   # NOTE: Override and set useIcon = false to use Awk instead of Icon.
   fffuu = haskell.lib.compose.justStaticExecutables (
@@ -4801,11 +4826,13 @@ with pkgs;
   };
 
   pkg-configUpstream = lowPrio (
-    pkg-config.override (old: {
-      pkg-config = old.pkg-config.override {
-        vanilla = true;
-      };
-    })
+    noMaintainersNorDependents (
+      pkg-config.override (old: {
+        pkg-config = old.pkg-config.override {
+          vanilla = true;
+        };
+      })
+    )
   );
 
   portableService = callPackage ../build-support/portable-service { };
@@ -4850,10 +4877,12 @@ with pkgs;
 
   rr = callPackage ../development/tools/analysis/rr { };
 
-  muonStandalone = muon.override {
-    embedSamurai = true;
-    buildDocs = false;
-  };
+  muonStandalone = noMaintainersNorDependents (
+    muon.override {
+      embedSamurai = true;
+      buildDocs = false;
+    }
+  );
 
   simpleBuildTool = sbt;
 
@@ -5041,7 +5070,7 @@ with pkgs;
   db48 = callPackage ../development/libraries/db/db-4.8.nix { };
   db5 = db53;
   db53 = callPackage ../development/libraries/db/db-5.3.nix { };
-  db6 = db60;
+  db6 = noMaintainersNorDependents db60;
   db60 = callPackage ../development/libraries/db/db-6.0.nix { };
   db62 = callPackage ../development/libraries/db/db-6.2.nix { };
 
@@ -5111,10 +5140,12 @@ with pkgs;
   fftwFloat = fftwSinglePrec; # the configure option is just an alias
   fftwLongDouble = fftw.override { precision = "long-double"; };
   # Need gcc >= 4.6.0 to build with FFTW with quad precision, but Darwin defaults to Clang
-  fftwQuad = fftw.override {
-    precision = "quad-precision";
-    stdenv = gccStdenv;
-  };
+  fftwQuad = noMaintainersNorDependents (
+    fftw.override {
+      precision = "quad-precision";
+      stdenv = gccStdenv;
+    }
+  );
   fftwMpi = fftw.override { enableMpi = true; };
 
   fltk_1_3-minimal = fltk_1_3.override {
@@ -5199,7 +5230,7 @@ with pkgs;
       }
   );
 
-  jsoncppSecureMemory = jsoncpp.override { secureMemory = true; };
+  jsoncppSecureMemory = noMaintainersNorDependents (jsoncpp.override { secureMemory = true; });
 
   # Provided by libc on Operating Systems that use the Extensible Linker Format.
   elf-header = if stdenv.hostPlatform.isElf then null else elf-header-real;
@@ -5519,9 +5550,11 @@ with pkgs;
   libffi = if stdenv.hostPlatform.isDarwin then darwin.libffi else libffiReal;
 
   # https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgpg-error.git;a=blob;f=README;h=fd6e1a83f55696c1f7a08f6dfca08b2d6b7617ec;hb=70058cd9f944d620764e57c838209afae8a58c78#l118
-  libgpg-error-gen-posix-lock-obj = libgpg-error.override {
-    genPosixLockObjOnly = true;
-  };
+  libgpg-error-gen-posix-lock-obj = noMaintainersNorDependents (
+    libgpg-error.override {
+      genPosixLockObjOnly = true;
+    }
+  );
 
   inherit (callPackage ../development/libraries/libliftoff { }) libliftoff_0_4 libliftoff_0_5;
   libliftoff = libliftoff_0_5;
@@ -5672,7 +5705,7 @@ with pkgs;
 
   luabind = callPackage ../development/libraries/luabind { lua = lua5_1; };
 
-  luabind_luajit = luabind.override { lua = luajit; };
+  luabind_luajit = noMaintainersNorDependents (luabind.override { lua = luajit; });
 
   luksmeta = callPackage ../development/libraries/luksmeta {
     asciidoc = asciidoc-full;
@@ -5748,7 +5781,7 @@ with pkgs;
     withGUI = false;
   };
 
-  mpeg2dec = libmpeg2;
+  mpeg2dec = noMaintainersNorDependents libmpeg2;
 
   msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
 
@@ -5795,7 +5828,7 @@ with pkgs;
       _: dicts
     );
 
-  nv-codec-headers-9 = nv-codec-headers.override { majorVersion = "9"; };
+  nv-codec-headers-9 = noMaintainersNorDependents (nv-codec-headers.override { majorVersion = "9"; });
   nv-codec-headers-10 = nv-codec-headers.override { majorVersion = "10"; };
   nv-codec-headers-11 = nv-codec-headers.override { majorVersion = "11"; };
   nv-codec-headers-12 = nv-codec-headers.override { majorVersion = "12"; };
@@ -6850,8 +6883,8 @@ with pkgs;
   };
 
   libmysqlclient = libmysqlclient_3_3;
-  libmysqlclient_3_1 = mariadb-connector-c_3_1;
-  libmysqlclient_3_2 = mariadb-connector-c_3_2;
+  libmysqlclient_3_1 = noMaintainersNorDependents mariadb-connector-c_3_1;
+  libmysqlclient_3_2 = noMaintainersNorDependents mariadb-connector-c_3_2;
   libmysqlclient_3_3 = mariadb-connector-c_3_3;
   mariadb-connector-c = mariadb-connector-c_3_3;
   mariadb-connector-c_3_1 = callPackage ../servers/sql/mariadb/connector-c/3_1.nix { };
@@ -7038,7 +7071,7 @@ with pkgs;
   batctl = callPackage ../os-specific/linux/batman-adv/batctl.nix { };
 
   bluez5 = bluez;
-  bluez5-experimental = bluez-experimental;
+  bluez5-experimental = noMaintainersNorDependents bluez-experimental;
 
   bluez-experimental = bluez.override {
     enableExperimental = true;
@@ -7325,9 +7358,11 @@ with pkgs;
 
   udev = if lib.meta.availableOn stdenv.hostPlatform systemdLibs then systemdLibs else libudev-zero;
 
-  sysvtools = sysvinit.override {
-    withoutInitTools = true;
-  };
+  sysvtools = noMaintainersNorDependents (
+    sysvinit.override {
+      withoutInitTools = true;
+    }
+  );
 
   # Upstream U-Boots:
   inherit (callPackage ../misc/uboot { })
@@ -7577,9 +7612,11 @@ with pkgs;
 
   papis = with python3Packages; toPythonApplication papis;
 
-  scheherazade-new = scheherazade.override {
-    version = "4.400";
-  };
+  scheherazade-new = noMaintainersNorDependents (
+    scheherazade.override {
+      version = "4.400";
+    }
+  );
 
   inherit (callPackages ../data/fonts/gdouros { })
     aegan
@@ -8083,7 +8120,7 @@ with pkgs;
     callPackages ../applications/graphics/inkscape/extensions.nix { }
   );
 
-  jackmix_jack1 = jackmix.override { jack = jack1; };
+  jackmix_jack1 = noMaintainersNorDependents (jackmix.override { jack = jack1; });
 
   inherit (callPackage ../applications/networking/cluster/k3s { })
     k3s_1_34
@@ -8101,7 +8138,7 @@ with pkgs;
 
   linkerd = callPackage ../applications/networking/cluster/linkerd { };
   linkerd_edge = callPackage ../applications/networking/cluster/linkerd/edge.nix { };
-  linkerd_stable = linkerd;
+  linkerd_stable = noMaintainersNorDependents linkerd;
 
   kubernetes-helm = callPackage ../applications/networking/cluster/helm { };
 
@@ -8350,16 +8387,20 @@ with pkgs;
     libmodplug = null;
   };
 
-  quodlibet-without-gst-plugins = quodlibet.override {
-    tag = "-without-gst-plugins";
-    withGstPlugins = false;
-  };
+  quodlibet-without-gst-plugins = noMaintainersNorDependents (
+    quodlibet.override {
+      tag = "-without-gst-plugins";
+      withGstPlugins = false;
+    }
+  );
 
-  quodlibet-xine = quodlibet.override {
-    tag = "-xine";
-    withGstreamerBackend = false;
-    withXineBackend = true;
-  };
+  quodlibet-xine = noMaintainersNorDependents (
+    quodlibet.override {
+      tag = "-xine";
+      withGstreamerBackend = false;
+      withXineBackend = true;
+    }
+  );
 
   quodlibet-full = quodlibet.override {
     inherit gtksourceview3;
@@ -8375,11 +8416,13 @@ with pkgs;
     withSoco = true;
   };
 
-  quodlibet-xine-full = quodlibet-full.override {
-    tag = "-xine-full";
-    withGstreamerBackend = false;
-    withXineBackend = true;
-  };
+  quodlibet-xine-full = noMaintainersNorDependents (
+    quodlibet-full.override {
+      tag = "-xine-full";
+      withGstreamerBackend = false;
+      withXineBackend = true;
+    }
+  );
 
   ringboard-wayland = callPackage ../by-name/ri/ringboard/package.nix { displayServer = "wayland"; };
 
@@ -8545,7 +8588,7 @@ with pkgs;
     inherit (linuxPackages) x86_energy_perf_policy;
   };
 
-  trustedqsl = tqsl; # Alias added 2019-02-10
+  trustedqsl = noMaintainersNorDependents tqsl; # Alias added 2019-02-10
 
   tinywl = callPackage ../applications/window-managers/tinywl {
     wlroots = wlroots_0_20;
@@ -8663,10 +8706,12 @@ with pkgs;
 
   vlc-bin-universal = vlc-bin.override { variant = "universal"; };
 
-  libvlc = vlc.override {
-    withQt5 = false;
-    onlyLibVLC = true;
-  };
+  libvlc = noMaintainersNorDependents (
+    vlc.override {
+      withQt5 = false;
+      onlyLibVLC = true;
+    }
+  );
 
   vscode = callPackage ../applications/editors/vscode/vscode.nix { };
   vscode-fhs = vscode.fhs;
@@ -8812,13 +8857,17 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  xmonad-log-applet-mate = xmonad-log-applet.override {
-    desktopSupport = "mate";
-  };
+  xmonad-log-applet-mate = noMaintainersNorDependents (
+    xmonad-log-applet.override {
+      desktopSupport = "mate";
+    }
+  );
 
-  xmonad-log-applet-xfce = xmonad-log-applet.override {
-    desktopSupport = "xfce4";
-  };
+  xmonad-log-applet-xfce = noMaintainersNorDependents (
+    xmonad-log-applet.override {
+      desktopSupport = "xfce4";
+    }
+  );
 
   libxpdf = callPackage ../applications/misc/xpdf/libxpdf.nix { };
 
@@ -8843,7 +8892,7 @@ with pkgs;
   zathura_mupdf = zathura.override { useMupdf = true; };
   zathura_poppler = zathura.override { useMupdf = false; };
 
-  zeroc-ice-cpp11 = zeroc-ice.override { cpp11 = true; };
+  zeroc-ice-cpp11 = noMaintainersNorDependents (zeroc-ice.override { cpp11 = true; });
 
   zed-editor-fhs = zed-editor.fhs;
 
@@ -8927,11 +8976,13 @@ with pkgs;
 
   cataclysm-dda-git = cataclysmDDA.git.tiles;
 
-  construoBase = construo.override {
-    withLibGL = false;
-    withLibGLU = false;
-    withLibglut = false;
-  };
+  construoBase = noMaintainersNorDependents (
+    construo.override {
+      withLibGL = false;
+      withLibGLU = false;
+      withLibglut = false;
+    }
+  );
 
   crawlTiles = callPackage ../by-name/cr/crawl/package.nix {
     tileMode = true;
@@ -9060,7 +9111,7 @@ with pkgs;
   tower-pixel-dungeon = callPackage ../by-name/sh/shattered-pixel-dungeon/tower-pixel-dungeon { };
 
   # get binaries without data built by Hydra
-  simutrans_binaries = lowPrio simutrans.binaries;
+  simutrans_binaries = lowPrio (noMaintainersNorDependents simutrans.binaries);
 
   steam-run = steam.run;
   steam-run-free = steam.run-free;
@@ -9072,7 +9123,7 @@ with pkgs;
   ut2004Packages = recurseIntoAttrs (callPackage ../by-name/ut/ut2004/packages.nix { });
 
   # To ensure vdrift's code is built on hydra
-  vdrift-bin = vdrift.bin;
+  vdrift-bin = noMaintainersNorDependents vdrift.bin;
 
   wesnoth-devel = callPackage ../by-name/we/wesnoth/package.nix { enableDevel = true; };
 
@@ -9508,7 +9559,7 @@ with pkgs;
     inherit (kubernetes-helm-wrapped.passthru) pluginsDir;
   };
 
-  hplipWithPlugin = hplip.override { withPlugin = true; };
+  hplipWithPlugin = noMaintainersNorDependents (hplip.override { withPlugin = true; });
 
   hjson = with python3Packages; toPythonApplication hjson;
 
diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
index 4a129f499800..23779a176cb3 100644
--- a/pkgs/top-level/darwin-packages.nix
+++ b/pkgs/top-level/darwin-packages.nix
@@ -17,6 +17,7 @@ in
   targetPackages,
   wrapBintoolsWith,
   config,
+  noMaintainersNorDependents,
 }:
 
 let
diff --git a/pkgs/top-level/emscripten-packages.nix b/pkgs/top-level/emscripten-packages.nix
index ac481a741505..d20c1a93ea66 100644
--- a/pkgs/top-level/emscripten-packages.nix
+++ b/pkgs/top-level/emscripten-packages.nix
@@ -46,6 +46,9 @@ rec {
           fi
           echo "================= /testing json_c using node ================="
         '';
+        meta = old.meta // {
+          hasNoMaintainersButDependents = false;
+        };
       });
 
   libxml2 =
diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index b66d6a2a8a85..3cf88e774cc3 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -182,6 +182,7 @@ rec {
         homepage = "https://github.com/openresty/lua-resty-core";
         license = lib.licenses.bsd3;
         maintainers = [ ];
+        hasNoMaintainersButDependents = true;
       };
     }
   ) { };
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 7ee255dfc4c7..62934b6b6e6b 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -22568,6 +22568,7 @@ with self;
         artistic1
         gpl1Plus
       ];
+      hasNoMaintainersButDependents = true;
     };
   };
 
@@ -25417,7 +25418,6 @@ with self;
         artistic1
         gpl1Plus
       ];
-      hasNoMaintainersButDependents = true;
     };
   };
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8fbd30ad1504..374966980f83 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5593,7 +5593,7 @@ self: super: with self; {
 
   elasticsearch9 = callPackage ../development/python-modules/elasticsearch9 { };
 
-  elasticsearchdsl = self.elasticsearch-dsl;
+  elasticsearchdsl = pkgs.noMaintainersNorDependents self.elasticsearch-dsl;
 
   electrickiwi-api = callPackage ../development/python-modules/electrickiwi-api { };
 
@@ -12526,7 +12526,7 @@ self: super: with self; {
 
   numba-scipy = callPackage ../development/python-modules/numba-scipy { };
 
-  numbaWithCuda = self.numba.override { cudaSupport = true; };
+  numbaWithCuda = pkgs.noMaintainersNorDependents (self.numba.override { cudaSupport = true; });
 
   numbagg = callPackage ../development/python-modules/numbagg { };
 
@@ -16668,7 +16668,7 @@ self: super: with self; {
 
   pysonos = callPackage ../development/python-modules/pysonos { };
 
-  pysoundfile = self.soundfile; # Alias added 23-06-2019
+  pysoundfile = pkgs.noMaintainersNorDependents self.soundfile; # Alias added 23-06-2019
 
   pyspark = callPackage ../development/python-modules/pyspark { };
 
@@ -20946,9 +20946,13 @@ self: super: with self; {
 
   tensorflow-probability = callPackage ../development/python-modules/tensorflow-probability { };
 
-  tensorflowWithCuda = self.tensorflow.override { cudaSupport = true; };
+  tensorflowWithCuda = pkgs.noMaintainersNorDependents (
+    self.tensorflow.override { cudaSupport = true; }
+  );
 
-  tensorflowWithoutCuda = self.tensorflow.override { cudaSupport = false; };
+  tensorflowWithoutCuda = pkgs.noMaintainersNorDependents (
+    self.tensorflow.override { cudaSupport = false; }
+  );
 
   tensorly = callPackage ../development/python-modules/tensorly { };
 
