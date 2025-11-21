From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop orivej
Date: Fri, 21 Nov 2025 17:12:01 +0000
Message-ID: <463812.patch.eeb6dc0081cc@nixpkgs.nixlore.dev>
In-Reply-To: <463812@nixpkgs.nixlore.dev>
References: <463812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463812/commits/eeb6dc0081cccb258456ca30eaeb65dd55535828
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/audio/reaper/default.nix                  | 1 -
 pkgs/applications/editors/rednotebook/default.nix           | 2 +-
 pkgs/applications/graphics/apngasm/2.nix                    | 2 +-
 pkgs/applications/graphics/apngasm/default.nix              | 2 +-
 pkgs/applications/misc/subsurface/default.nix               | 2 +-
 .../pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix  | 2 +-
 .../networking/instant-messengers/psi-plus/default.nix      | 1 -
 pkgs/applications/video/bino3d/default.nix                  | 2 +-
 pkgs/applications/video/qctools/default.nix                 | 2 +-
 pkgs/by-name/ae/aeolus-stops/package.nix                    | 1 -
 pkgs/by-name/ae/aeolus/package.nix                          | 1 -
 pkgs/by-name/as/aseprite/package.nix                        | 3 +--
 pkgs/by-name/aw/aws-c-cal/package.nix                       | 2 +-
 pkgs/by-name/aw/aws-c-common/package.nix                    | 1 -
 pkgs/by-name/aw/aws-c-event-stream/package.nix              | 2 +-
 pkgs/by-name/aw/aws-c-io/package.nix                        | 2 +-
 pkgs/by-name/aw/aws-checksums/package.nix                   | 2 +-
 pkgs/by-name/aw/aws-sdk-cpp/package.nix                     | 2 +-
 pkgs/by-name/bs/bs2b-lv2/package.nix                        | 2 +-
 pkgs/by-name/cc/cctz/package.nix                            | 2 +-
 pkgs/by-name/cl/claws-mail/package.nix                      | 1 -
 pkgs/by-name/co/convertall/package.nix                      | 2 +-
 pkgs/by-name/cr/croaring/package.nix                        | 2 +-
 pkgs/by-name/da/davinci-resolve/package.nix                 | 1 -
 pkgs/by-name/dd/ddrescueview/package.nix                    | 2 +-
 pkgs/by-name/dd/ddrutility/package.nix                      | 2 +-
 pkgs/by-name/dp/dpdk/package.nix                            | 1 -
 pkgs/by-name/eb/ebumeter/package.nix                        | 2 +-
 pkgs/by-name/fa/fasmg/package.nix                           | 2 +-
 pkgs/by-name/fm/fmit/package.nix                            | 2 +-
 pkgs/by-name/fu/fuse-emulator/package.nix                   | 2 +-
 pkgs/by-name/ga/gargoyle/package.nix                        | 2 +-
 pkgs/by-name/gy/gyroflow/package.nix                        | 2 +-
 pkgs/by-name/hy/hydrogen/package.nix                        | 2 +-
 pkgs/by-name/if/ifm/package.nix                             | 2 +-
 pkgs/by-name/ja/jack_capture/package.nix                    | 2 +-
 pkgs/by-name/ja/jam/package.nix                             | 1 -
 pkgs/by-name/jc/jconvolver/package.nix                      | 2 +-
 pkgs/by-name/ka/kapow/package.nix                           | 2 +-
 pkgs/by-name/km/kmetronome/package.nix                      | 2 +-
 pkgs/by-name/li/libcerf/package.nix                         | 2 +-
 pkgs/by-name/li/libcpuid/package.nix                        | 3 +--
 pkgs/by-name/li/libdeflate/package.nix                      | 1 -
 pkgs/by-name/li/libfixposix/package.nix                     | 1 -
 pkgs/by-name/li/libinstpatch/package.nix                    | 2 +-
 pkgs/by-name/li/libipt/package.nix                          | 2 +-
 pkgs/by-name/li/libnatpmp/package.nix                       | 2 +-
 pkgs/by-name/li/libnetfilter_log/package.nix                | 2 +-
 pkgs/by-name/li/libopenaptx/package.nix                     | 2 +-
 pkgs/by-name/li/libsignal-protocol-c/package.nix            | 2 +-
 pkgs/by-name/li/libslirp/package.nix                        | 2 +-
 pkgs/by-name/li/libspectrum/package.nix                     | 2 +-
 pkgs/by-name/ma/mailutils/package.nix                       | 2 +-
 pkgs/by-name/ma/mamba/package.nix                           | 1 -
 pkgs/by-name/md/mdk-sdk/package.nix                         | 2 +-
 pkgs/by-name/mi/midicsv/package.nix                         | 2 +-
 pkgs/by-name/mu/mup/package.nix                             | 2 +-
 pkgs/by-name/mu/muse-sounds-manager/package.nix             | 1 -
 pkgs/by-name/mu/muse/package.nix                            | 2 +-
 pkgs/by-name/mu/musescore/package.nix                       | 1 -
 pkgs/by-name/my/mysql84/package.nix                         | 3 +--
 pkgs/by-name/ni/ninja/package.nix                           | 1 -
 pkgs/by-name/no/nootka/package.nix                          | 1 -
 pkgs/by-name/ob/objconv/package.nix                         | 2 +-
 pkgs/by-name/op/opensoundmeter/package.nix                  | 2 +-
 pkgs/by-name/pa/patchance/package.nix                       | 2 +-
 pkgs/by-name/pi/pianobooster/package.nix                    | 2 +-
 pkgs/by-name/po/poco/package.nix                            | 1 -
 pkgs/by-name/po/polyphone/package.nix                       | 1 -
 pkgs/by-name/pr/praat/package.nix                           | 2 +-
 pkgs/by-name/pr/proteus/package.nix                         | 2 +-
 pkgs/by-name/qa/qastools/package.nix                        | 1 -
 pkgs/by-name/qh/qhull/package.nix                           | 2 +-
 pkgs/by-name/qt/qtads/package.nix                           | 2 +-
 pkgs/by-name/ra/raysession/package.nix                      | 2 +-
 pkgs/by-name/ro/rocksndiamonds/package.nix                  | 2 +-
 pkgs/by-name/ro/roomeqwizard/package.nix                    | 1 -
 pkgs/by-name/s2/s2n-tls/package.nix                         | 2 +-
 pkgs/by-name/sc/sc-controller/package.nix                   | 1 -
 pkgs/by-name/se/seq66/package.nix                           | 2 +-
 pkgs/by-name/se/serf/package.nix                            | 1 -
 pkgs/by-name/sl/slirp4netns/package.nix                     | 2 +-
 pkgs/by-name/sm/smpeg2/package.nix                          | 2 +-
 pkgs/by-name/so/solfege/package.nix                         | 1 -
 pkgs/by-name/so/sonivox/package.nix                         | 2 +-
 pkgs/by-name/so/soundtouch/package.nix                      | 2 +-
 pkgs/by-name/sp/spdk/package.nix                            | 2 +-
 pkgs/by-name/su/surge-XT/package.nix                        | 1 -
 pkgs/by-name/su/surge/package.nix                           | 1 -
 pkgs/by-name/sw/swig/package.nix                            | 2 +-
 pkgs/by-name/to/tonelib-gfx/package.nix                     | 1 -
 pkgs/by-name/to/tonelib-noisereducer/package.nix            | 2 +-
 pkgs/by-name/to/tony/package.nix                            | 2 +-
 pkgs/by-name/tu/tunefish/package.nix                        | 2 +-
 pkgs/by-name/un/unifdef/package.nix                         | 2 +-
 pkgs/by-name/un/unionfs-fuse/package.nix                    | 2 +-
 pkgs/by-name/ve/verbiste/package.nix                        | 2 +-
 pkgs/by-name/vi/video-compare/package.nix                   | 2 +-
 pkgs/by-name/vm/vmpk/package.nix                            | 2 +-
 pkgs/by-name/wc/wcc/package.nix                             | 1 -
 pkgs/by-name/x4/x42-avldrums/package.nix                    | 1 -
 pkgs/by-name/x4/x42-gmsynth/package.nix                     | 2 +-
 pkgs/by-name/x4/x42-plugins/package.nix                     | 1 -
 pkgs/by-name/xx/xxHash/package.nix                          | 2 +-
 pkgs/by-name/ys/ysfx/package.nix                            | 2 +-
 pkgs/by-name/zi/zita-ajbridge/package.nix                   | 2 +-
 pkgs/by-name/zi/zita-at1/package.nix                        | 2 +-
 pkgs/development/compilers/fasm/bin.nix                     | 2 +-
 pkgs/development/cuda-modules/packages/nccl.nix             | 1 -
 pkgs/development/libraries/libunwind/default.nix            | 2 +-
 pkgs/development/python-modules/bokeh/default.nix           | 2 +-
 pkgs/development/python-modules/libsavitar/default.nix      | 2 +-
 pkgs/development/python-modules/pebble/default.nix          | 2 +-
 pkgs/development/python-modules/yappi/default.nix           | 2 +-
 pkgs/development/tools/misc/cvise/default.nix               | 2 +-
 pkgs/servers/sql/mysql/8.0.x.nix                            | 2 +-
 pkgs/tools/compression/zstd/default.nix                     | 2 +-
 pkgs/tools/networking/mtr/default.nix                       | 1 -
 119 files changed, 87 insertions(+), 127 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4c9c963d7a66..2b8f74e564ce 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19614,12 +19614,6 @@
     githubId = 135209509;
     name = "Oliver Richter";
   };
-  orivej = {
-    email = "orivej@gmx.fr";
-    github = "orivej";
-    githubId = 101514;
-    name = "Orivej Desh";
-  };
   ornxka = {
     email = "ornxka@littledevil.sh";
     github = "warmdarksea";
diff --git a/pkgs/applications/audio/reaper/default.nix b/pkgs/applications/audio/reaper/default.nix
index ce4d4abc9a07..fa658db9ce7f 100644
--- a/pkgs/applications/audio/reaper/default.nix
+++ b/pkgs/applications/audio/reaper/default.nix
@@ -150,7 +150,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       atinba
       ilian
-      orivej
       uniquepointer
       viraptor
     ];
diff --git a/pkgs/applications/editors/rednotebook/default.nix b/pkgs/applications/editors/rednotebook/default.nix
index 5e595be24ada..c6287da7111f 100644
--- a/pkgs/applications/editors/rednotebook/default.nix
+++ b/pkgs/applications/editors/rednotebook/default.nix
@@ -57,7 +57,7 @@ buildPythonApplication rec {
     changelog = "https://github.com/jendrikseipp/rednotebook/blob/${src.tag}/CHANGELOG.md";
     description = "Modern journal that includes a calendar navigation, customizable templates, export functionality and word clouds";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "rednotebook";
   };
 }
diff --git a/pkgs/applications/graphics/apngasm/2.nix b/pkgs/applications/graphics/apngasm/2.nix
index 7a7084cc17ce..dfa5e5eef2ab 100644
--- a/pkgs/applications/graphics/apngasm/2.nix
+++ b/pkgs/applications/graphics/apngasm/2.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     mainProgram = "apngasm";
     homepage = "https://apngasm.sourceforge.net/";
     license = licenses.zlib;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 
diff --git a/pkgs/applications/graphics/apngasm/default.nix b/pkgs/applications/graphics/apngasm/default.nix
index f3e073ee9759..a748883f2795 100644
--- a/pkgs/applications/graphics/apngasm/default.nix
+++ b/pkgs/applications/graphics/apngasm/default.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     description = "Create an APNG from multiple PNG files";
     homepage = "https://github.com/apngasm/apngasm";
     license = licenses.zlib;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "apngasm";
   };
diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index 1d169501e94a..595d60a05238 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -106,7 +106,7 @@ let
     meta = with lib; {
       inherit (src.meta) homepage;
       description = "QtLocation plugin for Google maps tile API";
-      maintainers = with maintainers; [ orivej ];
+      maintainers = [ ];
       license = licenses.mit;
       platforms = platforms.all;
     };
diff --git a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
index bae5df8c6333..da664ff0af27 100644
--- a/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
+++ b/pkgs/applications/networking/instant-messengers/pidgin/pidgin-plugins/pidgin-xmpp-receipts/default.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation {
     description = "Message delivery receipts (XEP-0184) Pidgin plugin";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
index 1d9c0bd444c5..86d1f2f7f260 100644
--- a/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
+++ b/pkgs/applications/networking/instant-messengers/psi-plus/default.nix
@@ -111,7 +111,6 @@ mkDerivation rec {
     description = "XMPP (Jabber) client based on Qt5";
     mainProgram = "psi-plus";
     maintainers = with lib.maintainers; [
-      orivej
       unclechu
     ];
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/applications/video/bino3d/default.nix b/pkgs/applications/video/bino3d/default.nix
index d827b14f5869..733e0869500c 100644
--- a/pkgs/applications/video/bino3d/default.nix
+++ b/pkgs/applications/video/bino3d/default.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://bino3d.org/";
     sourceProvenance = [ lib.sourceTypes.fromSource ];
     license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     mainProgram = "bino";
   };
diff --git a/pkgs/applications/video/qctools/default.nix b/pkgs/applications/video/qctools/default.nix
index a2a6d6658367..0849d92401cb 100644
--- a/pkgs/applications/video/qctools/default.nix
+++ b/pkgs/applications/video/qctools/default.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     description = "Audiovisual analytics and filtering of video files";
     homepage = "https://mediaarea.net/QCTools";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ae/aeolus-stops/package.nix b/pkgs/by-name/ae/aeolus-stops/package.nix
index ad53cee02e76..a72975b3deb7 100644
--- a/pkgs/by-name/ae/aeolus-stops/package.nix
+++ b/pkgs/by-name/ae/aeolus-stops/package.nix
@@ -34,7 +34,6 @@ stdenvNoCC.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       nico202
-      orivej
     ];
   };
 }
diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index 958fed5b073e..0ad7eb995e42 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       nico202
-      orivej
     ];
     mainProgram = "aeolus";
   };
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index ef4412988998..5897f83913cb 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -167,8 +167,7 @@ clangStdenv.mkDerivation (finalAttrs: {
                 - Pixel-art specific tools like filled Contour, Polygon, Shading mode, etc.
                 - Onion skinning.
     '';
-    maintainers = with lib.maintainers; [
-      orivej
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
     mainProgram = "aseprite";
diff --git a/pkgs/by-name/aw/aws-c-cal/package.nix b/pkgs/by-name/aw/aws-c-cal/package.nix
index 97689d28c004..1432af7407b7 100644
--- a/pkgs/by-name/aw/aws-c-cal/package.nix
+++ b/pkgs/by-name/aw/aws-c-cal/package.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/awslabs/aws-c-cal";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/aw/aws-c-common/package.nix b/pkgs/by-name/aw/aws-c-common/package.nix
index 33d8dd77c2c1..1648736d7985 100644
--- a/pkgs/by-name/aw/aws-c-common/package.nix
+++ b/pkgs/by-name/aw/aws-c-common/package.nix
@@ -60,7 +60,6 @@ stdenv.mkDerivation rec {
     # https://github.com/awslabs/aws-c-common/issues/1175
     badPlatforms = platforms.bigEndian;
     maintainers = with maintainers; [
-      orivej
       r-burns
     ];
   };
diff --git a/pkgs/by-name/aw/aws-c-event-stream/package.nix b/pkgs/by-name/aw/aws-c-event-stream/package.nix
index 93a7d254ad02..e9c6c94b8fe8 100644
--- a/pkgs/by-name/aw/aws-c-event-stream/package.nix
+++ b/pkgs/by-name/aw/aws-c-event-stream/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-event-stream";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/aw/aws-c-io/package.nix b/pkgs/by-name/aw/aws-c-io/package.nix
index f130056cdada..48565c67d03d 100644
--- a/pkgs/by-name/aw/aws-c-io/package.nix
+++ b/pkgs/by-name/aw/aws-c-io/package.nix
@@ -42,6 +42,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-c-io";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/aw/aws-checksums/package.nix b/pkgs/by-name/aw/aws-checksums/package.nix
index 1b7d8fb34668..a02fb29573f2 100644
--- a/pkgs/by-name/aw/aws-checksums/package.nix
+++ b/pkgs/by-name/aw/aws-checksums/package.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/awslabs/aws-checksums";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/aw/aws-sdk-cpp/package.nix b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
index 4471a43b9243..b78a3a84e9f7 100644
--- a/pkgs/by-name/aw/aws-sdk-cpp/package.nix
+++ b/pkgs/by-name/aw/aws-sdk-cpp/package.nix
@@ -161,7 +161,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/aws/aws-sdk-cpp";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     # building ec2 runs out of memory: cc1plus: out of memory allocating 33554372 bytes after a total of 74424320 bytes
     broken = stdenv.buildPlatform.is32bit && ((builtins.elem "ec2" apis) || (builtins.elem "*" apis));
   };
diff --git a/pkgs/by-name/bs/bs2b-lv2/package.nix b/pkgs/by-name/bs/bs2b-lv2/package.nix
index 7bc5d979aae9..d8dfddf1f2ce 100644
--- a/pkgs/by-name/bs/bs2b-lv2/package.nix
+++ b/pkgs/by-name/bs/bs2b-lv2/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     description = "LV2 plugin for using Bauer stereophonic-to-binaural DSP library";
     homepage = "https://github.com/nilninull/bs2b-lv2";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/cc/cctz/package.nix b/pkgs/by-name/cc/cctz/package.nix
index e8fb32213268..c657e72144cd 100644
--- a/pkgs/by-name/cc/cctz/package.nix
+++ b/pkgs/by-name/cc/cctz/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/google/cctz";
     description = "C++ library for translating between absolute and civil times";
     license = licenses.asl20;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index 43c7b2a91651..26025531421f 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -352,7 +352,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       fpletz
       globin
-      orivej
       oxzi
       ajs124
     ];
diff --git a/pkgs/by-name/co/convertall/package.nix b/pkgs/by-name/co/convertall/package.nix
index 93dab99a2454..5059f507a1ee 100644
--- a/pkgs/by-name/co/convertall/package.nix
+++ b/pkgs/by-name/co/convertall/package.nix
@@ -22,7 +22,7 @@ flutter329.buildFlutterApplication rec {
     description = "Graphical unit converter";
     mainProgram = "convertall";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/cr/croaring/package.nix b/pkgs/by-name/cr/croaring/package.nix
index 38d833a6d5e0..0d0b0e38ea22 100644
--- a/pkgs/by-name/cr/croaring/package.nix
+++ b/pkgs/by-name/cr/croaring/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = [ lib.maintainers.orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 6e27a854efc1..976d4ce7cdb9 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -304,7 +304,6 @@ buildFHSEnv {
     license = licenses.unfree;
     maintainers = with maintainers; [
       amarshall
-      orivej
       XBagon
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/dd/ddrescueview/package.nix b/pkgs/by-name/dd/ddrescueview/package.nix
index 91e834ec9376..68a033e75fe3 100644
--- a/pkgs/by-name/dd/ddrescueview/package.nix
+++ b/pkgs/by-name/dd/ddrescueview/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/ddrescueview/";
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "ddrescueview";
   };
 }
diff --git a/pkgs/by-name/dd/ddrutility/package.nix b/pkgs/by-name/dd/ddrutility/package.nix
index 7756e23b2b11..29851155fad9 100644
--- a/pkgs/by-name/dd/ddrutility/package.nix
+++ b/pkgs/by-name/dd/ddrutility/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/ddrutility/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 9cb1ea784814..990dc77f9935 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -113,7 +113,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     maintainers = with maintainers; [
-      orivej
       mic92
       zhaofengli
     ];
diff --git a/pkgs/by-name/eb/ebumeter/package.nix b/pkgs/by-name/eb/ebumeter/package.nix
index 3249c179cead..5dc093462e81 100644
--- a/pkgs/by-name/eb/ebumeter/package.nix
+++ b/pkgs/by-name/eb/ebumeter/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     description = "Level metering according to the EBU R-128 recommendation";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/index.html";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/fa/fasmg/package.nix b/pkgs/by-name/fa/fasmg/package.nix
index 6c6d7e2e4dc6..517ca9c47029 100644
--- a/pkgs/by-name/fa/fasmg/package.nix
+++ b/pkgs/by-name/fa/fasmg/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     mainProgram = "fasmg";
     homepage = "https://flatassembler.net";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = with platforms; intersectLists (linux ++ darwin) x86;
   };
 }
diff --git a/pkgs/by-name/fm/fmit/package.nix b/pkgs/by-name/fm/fmit/package.nix
index 327732c18860..b49b60e60747 100644
--- a/pkgs/by-name/fm/fmit/package.nix
+++ b/pkgs/by-name/fm/fmit/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "http://gillesdegottex.github.io/fmit/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/fu/fuse-emulator/package.nix b/pkgs/by-name/fu/fuse-emulator/package.nix
index e23b1a1e64ce..dbba4d6f75b8 100644
--- a/pkgs/by-name/fu/fuse-emulator/package.nix
+++ b/pkgs/by-name/fu/fuse-emulator/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation rec {
     mainProgram = "fuse";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 63e8fdba53ea..986b901fce51 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -89,6 +89,6 @@ stdenv.mkDerivation rec {
     description = "Interactive fiction interpreter GUI";
     mainProgram = "gargoyle";
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/gy/gyroflow/package.nix b/pkgs/by-name/gy/gyroflow/package.nix
index d9fa5ab9cd43..0b858f385e33 100644
--- a/pkgs/by-name/gy/gyroflow/package.nix
+++ b/pkgs/by-name/gy/gyroflow/package.nix
@@ -147,7 +147,7 @@ rustPlatform.buildRustPackage rec {
       gpl3Plus
       cc0
     ];
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/hy/hydrogen/package.nix b/pkgs/by-name/hy/hydrogen/package.nix
index 18973fcee8db..d8388fe5320f 100644
--- a/pkgs/by-name/hy/hydrogen/package.nix
+++ b/pkgs/by-name/hy/hydrogen/package.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://www.hydrogen-music.org";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/if/ifm/package.nix b/pkgs/by-name/if/ifm/package.nix
index 8b86542027f4..fb84f7f50a10 100644
--- a/pkgs/by-name/if/ifm/package.nix
+++ b/pkgs/by-name/if/ifm/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation {
     description = "Interactive fiction mapper";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ja/jack_capture/package.nix b/pkgs/by-name/ja/jack_capture/package.nix
index 6dc085a27a6b..25622193a3c0 100644
--- a/pkgs/by-name/ja/jack_capture/package.nix
+++ b/pkgs/by-name/ja/jack_capture/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     mainProgram = "jack_capture";
     homepage = "https://github.com/kmatheussen/jack_capture/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ja/jam/package.nix b/pkgs/by-name/ja/jam/package.nix
index 6f981814d4cc..778a00b087c8 100644
--- a/pkgs/by-name/ja/jam/package.nix
+++ b/pkgs/by-name/ja/jam/package.nix
@@ -118,7 +118,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "jam";
     maintainers = with lib.maintainers; [
       impl
-      orivej
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/jc/jconvolver/package.nix b/pkgs/by-name/jc/jconvolver/package.nix
index 8ccf37a79f68..89cb290b9613 100644
--- a/pkgs/by-name/jc/jconvolver/package.nix
+++ b/pkgs/by-name/jc/jconvolver/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation rec {
     description = "JACK client and audio file convolver with reverb samples";
     homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ka/kapow/package.nix b/pkgs/by-name/ka/kapow/package.nix
index 789c9ef19cd9..d25c5e04b952 100644
--- a/pkgs/by-name/ka/kapow/package.nix
+++ b/pkgs/by-name/ka/kapow/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     description = "Punch clock to track time spent on projects";
     mainProgram = "kapow";
     homepage = "https://gottcode.org/kapow/";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
     license = licenses.gpl3Plus;
   };
diff --git a/pkgs/by-name/km/kmetronome/package.nix b/pkgs/by-name/km/kmetronome/package.nix
index bfd408cda384..ab67f25eadc9 100644
--- a/pkgs/by-name/km/kmetronome/package.nix
+++ b/pkgs/by-name/km/kmetronome/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kmetronome.sourceforge.io/";
     description = "ALSA MIDI metronome with Qt interface";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "kmetronome";
   };
diff --git a/pkgs/by-name/li/libcerf/package.nix b/pkgs/by-name/li/libcerf/package.nix
index d405eeddf822..37d1d0a912ee 100644
--- a/pkgs/by-name/li/libcerf/package.nix
+++ b/pkgs/by-name/li/libcerf/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     description = "Complex error (erf), Dawson, Faddeeva, and Voigt function library";
     homepage = "https://jugit.fz-juelich.de/mlz/libcerf";
     license = licenses.mit;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/li/libcpuid/package.nix b/pkgs/by-name/li/libcpuid/package.nix
index 8bd2cb2b68d1..1bf5a7e51762 100644
--- a/pkgs/by-name/li/libcpuid/package.nix
+++ b/pkgs/by-name/li/libcpuid/package.nix
@@ -24,8 +24,7 @@ stdenv.mkDerivation rec {
     mainProgram = "cpuid_tool";
     changelog = "https://raw.githubusercontent.com/anrieff/libcpuid/master/ChangeLog";
     license = licenses.bsd2;
-    maintainers = with maintainers; [
-      orivej
+    maintainers = [
     ];
     platforms = platforms.x86;
   };
diff --git a/pkgs/by-name/li/libdeflate/package.nix b/pkgs/by-name/li/libdeflate/package.nix
index 0a14d75ea7dc..32a10b194665 100644
--- a/pkgs/by-name/li/libdeflate/package.nix
+++ b/pkgs/by-name/li/libdeflate/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ebiggers/libdeflate/blob/v${finalAttrs.version}/NEWS.md";
     platforms = platforms.unix ++ platforms.windows;
     maintainers = with maintainers; [
-      orivej
       kaction
     ];
     pkgConfigModules = [ "libdeflate" ];
diff --git a/pkgs/by-name/li/libfixposix/package.nix b/pkgs/by-name/li/libfixposix/package.nix
index 7dbb03078a04..e0fbd8873e82 100644
--- a/pkgs/by-name/li/libfixposix/package.nix
+++ b/pkgs/by-name/li/libfixposix/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     description = "Thin wrapper over POSIX syscalls and some replacement functionality";
     license = licenses.boost;
     maintainers = with maintainers; [
-      orivej
       raskin
     ];
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/by-name/li/libinstpatch/package.nix b/pkgs/by-name/li/libinstpatch/package.nix
index 0bb2052e4d3a..9b95120613e4 100644
--- a/pkgs/by-name/li/libinstpatch/package.nix
+++ b/pkgs/by-name/li/libinstpatch/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     homepage = "http://www.swamiproject.org/";
     description = "MIDI instrument patch files support library";
     license = licenses.lgpl21;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libipt/package.nix b/pkgs/by-name/li/libipt/package.nix
index 022f765c0954..75c10f53f437 100644
--- a/pkgs/by-name/li/libipt/package.nix
+++ b/pkgs/by-name/li/libipt/package.nix
@@ -38,6 +38,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/intel/libipt";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libnatpmp/package.nix b/pkgs/by-name/li/libnatpmp/package.nix
index 95ec99a73630..c09ae36ec95d 100644
--- a/pkgs/by-name/li/libnatpmp/package.nix
+++ b/pkgs/by-name/li/libnatpmp/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     description = "NAT-PMP client";
     homepage = "http://miniupnp.free.fr/libnatpmp.html";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "natpmpc";
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/li/libnetfilter_log/package.nix b/pkgs/by-name/li/libnetfilter_log/package.nix
index 93d6d4b861f1..3229cd78e14b 100644
--- a/pkgs/by-name/li/libnetfilter_log/package.nix
+++ b/pkgs/by-name/li/libnetfilter_log/package.nix
@@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
     homepage = "https://netfilter.org/projects/libnetfilter_log/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libopenaptx/package.nix b/pkgs/by-name/li/libopenaptx/package.nix
index a4abae533817..9f9d7d4f8308 100644
--- a/pkgs/by-name/li/libopenaptx/package.nix
+++ b/pkgs/by-name/li/libopenaptx/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Plus;
     homepage = "https://github.com/pali/libopenaptx";
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libsignal-protocol-c/package.nix b/pkgs/by-name/li/libsignal-protocol-c/package.nix
index 8870cb6a44dd..7047e18fd005 100644
--- a/pkgs/by-name/li/libsignal-protocol-c/package.nix
+++ b/pkgs/by-name/li/libsignal-protocol-c/package.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/signalapp/libsignal-protocol-c";
     license = licenses.gpl3;
     platforms = platforms.all;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/li/libslirp/package.nix b/pkgs/by-name/li/libslirp/package.nix
index 8900e5c43d68..9411bd2aac33 100644
--- a/pkgs/by-name/li/libslirp/package.nix
+++ b/pkgs/by-name/li/libslirp/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     description = "General purpose TCP-IP emulator";
     homepage = "https://gitlab.freedesktop.org/slirp/libslirp";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/li/libspectrum/package.nix b/pkgs/by-name/li/libspectrum/package.nix
index 389334300593..a681b636835b 100644
--- a/pkgs/by-name/li/libspectrum/package.nix
+++ b/pkgs/by-name/li/libspectrum/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation rec {
     description = "ZX Spectrum input and output support library";
     license = licenses.gpl2Plus;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ma/mailutils/package.nix b/pkgs/by-name/ma/mailutils/package.nix
index 5dbd1bcff9bc..d70c39d7b8b5 100644
--- a/pkgs/by-name/ma/mailutils/package.nix
+++ b/pkgs/by-name/ma/mailutils/package.nix
@@ -141,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
       gpl3Plus # tools
     ];
 
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
 
     homepage = "https://www.gnu.org/software/mailutils/";
     changelog = "https://git.savannah.gnu.org/cgit/mailutils.git/tree/NEWS";
diff --git a/pkgs/by-name/ma/mamba/package.nix b/pkgs/by-name/ma/mamba/package.nix
index 49a06c146c13..53d604fccb03 100644
--- a/pkgs/by-name/ma/mamba/package.nix
+++ b/pkgs/by-name/ma/mamba/package.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     license = licenses.bsd0;
     maintainers = with maintainers; [
       magnetophon
-      orivej
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/md/mdk-sdk/package.nix b/pkgs/by-name/md/mdk-sdk/package.nix
index 2530a5a7f7ca..4c5debee5899 100644
--- a/pkgs/by-name/md/mdk-sdk/package.nix
+++ b/pkgs/by-name/md/mdk-sdk/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     description = "Multimedia development kit";
     homepage = "https://github.com/wang-bin/mdk-sdk";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
diff --git a/pkgs/by-name/mi/midicsv/package.nix b/pkgs/by-name/mi/midicsv/package.nix
index 5712040004b7..330be90a045b 100644
--- a/pkgs/by-name/mi/midicsv/package.nix
+++ b/pkgs/by-name/mi/midicsv/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     description = "Losslessly translate MIDI to CSV and back";
     homepage = "https://www.fourmilab.ch/webtools/midicsv/";
     license = licenses.publicDomain;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/mu/mup/package.nix b/pkgs/by-name/mu/mup/package.nix
index 036000338044..d119bc58788d 100644
--- a/pkgs/by-name/mu/mup/package.nix
+++ b/pkgs/by-name/mu/mup/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     homepage = "http://www.arkkra.com/";
     description = "Music typesetting program (ASCII to PostScript and MIDI)";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 53c928f30a8c..a41548da7c7a 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.unfree;
     mainProgram = "muse-sounds-manager";
     maintainers = with lib.maintainers; [
-      orivej
       sarunint
     ];
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/mu/muse/package.nix b/pkgs/by-name/mu/muse/package.nix
index 411bc19c4c0f..ff1bdfd0131f 100644
--- a/pkgs/by-name/mu/muse/package.nix
+++ b/pkgs/by-name/mu/muse/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
       it is published under the GNU General Public License.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "muse4";
   };
diff --git a/pkgs/by-name/mu/musescore/package.nix b/pkgs/by-name/mu/musescore/package.nix
index 49d15577716c..1edd568c179c 100644
--- a/pkgs/by-name/mu/musescore/package.nix
+++ b/pkgs/by-name/mu/musescore/package.nix
@@ -172,7 +172,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       vandenoever
       doronbehar
-      orivej
     ];
     mainProgram = "mscore";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/my/mysql84/package.nix b/pkgs/by-name/my/mysql84/package.nix
index 22a1752e0df7..c769361caa97 100644
--- a/pkgs/by-name/my/mysql84/package.nix
+++ b/pkgs/by-name/my/mysql84/package.nix
@@ -117,8 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.mysql.com/";
     description = "World's most popular open source database";
     license = licenses.gpl2;
-    maintainers = with maintainers; [
-      orivej
+    maintainers = [
     ];
     platforms = platforms.unix;
   };
diff --git a/pkgs/by-name/ni/ninja/package.nix b/pkgs/by-name/ni/ninja/package.nix
index b2d143cbc63d..0f1b424db2a0 100644
--- a/pkgs/by-name/ni/ninja/package.nix
+++ b/pkgs/by-name/ni/ninja/package.nix
@@ -129,7 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       thoughtpolice
       bjornfor
-      orivej
     ];
   };
 })
diff --git a/pkgs/by-name/no/nootka/package.nix b/pkgs/by-name/no/nootka/package.nix
index 2df4170944e4..5e0a1fb1436b 100644
--- a/pkgs/by-name/no/nootka/package.nix
+++ b/pkgs/by-name/no/nootka/package.nix
@@ -57,7 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       mmlb
-      orivej
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ob/objconv/package.nix b/pkgs/by-name/ob/objconv/package.nix
index f68c998b7bd4..240d4c90d216 100644
--- a/pkgs/by-name/ob/objconv/package.nix
+++ b/pkgs/by-name/ob/objconv/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     mainProgram = "objconv";
     homepage = "https://www.agner.org/optimize/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/op/opensoundmeter/package.nix b/pkgs/by-name/op/opensoundmeter/package.nix
index 003c6e89e328..9d6d441fec14 100644
--- a/pkgs/by-name/op/opensoundmeter/package.nix
+++ b/pkgs/by-name/op/opensoundmeter/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     homepage = "https://opensoundmeter.com/";
     license = licenses.gpl3Plus;
     mainProgram = "OpenSoundMeter";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/pa/patchance/package.nix b/pkgs/by-name/pa/patchance/package.nix
index dbe985fd808f..c96e24d86aaa 100644
--- a/pkgs/by-name/pa/patchance/package.nix
+++ b/pkgs/by-name/pa/patchance/package.nix
@@ -58,7 +58,7 @@ python3Packages.buildPythonApplication rec {
     description = "JACK Patchbay GUI";
     mainProgram = "patchance";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/pi/pianobooster/package.nix b/pkgs/by-name/pi/pianobooster/package.nix
index 178c2d1466c6..c13f2aaf283e 100644
--- a/pkgs/by-name/pi/pianobooster/package.nix
+++ b/pkgs/by-name/pi/pianobooster/package.nix
@@ -74,6 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/pianobooster/PianoBooster";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
index 875003a34284..89ac98ee03a6 100644
--- a/pkgs/by-name/po/poco/package.nix
+++ b/pkgs/by-name/po/poco/package.nix
@@ -112,7 +112,6 @@ stdenv.mkDerivation rec {
     description = "Cross-platform C++ libraries with a network/internet focus";
     license = licenses.boost;
     maintainers = with maintainers; [
-      orivej
       tomodachi94
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/po/polyphone/package.nix b/pkgs/by-name/po/polyphone/package.nix
index e416259aab08..070f7d869ffc 100644
--- a/pkgs/by-name/po/polyphone/package.nix
+++ b/pkgs/by-name/po/polyphone/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
       maxdamantus
-      orivej
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/pr/praat/package.nix b/pkgs/by-name/pr/praat/package.nix
index 8b3ebd56dc86..5c46bd5bc2d7 100644
--- a/pkgs/by-name/pr/praat/package.nix
+++ b/pkgs/by-name/pr/praat/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.fon.hum.uva.nl/praat/";
     changelog = "https://github.com/praat/praat.github.io/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus; # Has some 3rd-party code in it though
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index 9e6d6606e966..02144ddc306a 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/GuitarML/Proteus";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "Proteus";
   };
 }
diff --git a/pkgs/by-name/qa/qastools/package.nix b/pkgs/by-name/qa/qastools/package.nix
index 5a85c7c7ff04..dbdb43bf8cf8 100644
--- a/pkgs/by-name/qa/qastools/package.nix
+++ b/pkgs/by-name/qa/qastools/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       avnik
-      orivej
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/qh/qhull/package.nix b/pkgs/by-name/qh/qhull/package.nix
index a315ea25dec8..1cdbdfe4ed0a 100644
--- a/pkgs/by-name/qh/qhull/package.nix
+++ b/pkgs/by-name/qh/qhull/package.nix
@@ -36,6 +36,6 @@ stdenv.mkDerivation rec {
     description = "Compute the convex hull, Delaunay triangulation, Voronoi diagram and more";
     license = licenses.qhull;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/qt/qtads/package.nix b/pkgs/by-name/qt/qtads/package.nix
index ae92c2f70003..c9b561623b5c 100644
--- a/pkgs/by-name/qt/qtads/package.nix
+++ b/pkgs/by-name/qt/qtads/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "qtads";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
index 27cfceef16e6..0eb2bc77a78b 100644
--- a/pkgs/by-name/ra/raysession/package.nix
+++ b/pkgs/by-name/ra/raysession/package.nix
@@ -64,7 +64,7 @@ python3Packages.buildPythonApplication rec {
     homepage = "https://github.com/Houston4444/RaySession";
     description = "Session manager for Linux musical programs";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ro/rocksndiamonds/package.nix b/pkgs/by-name/ro/rocksndiamonds/package.nix
index 9091dc837ef4..74d7d3db0b8b 100644
--- a/pkgs/by-name/ro/rocksndiamonds/package.nix
+++ b/pkgs/by-name/ro/rocksndiamonds/package.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.artsoft.org/rocksndiamonds/";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ro/roomeqwizard/package.nix b/pkgs/by-name/ro/roomeqwizard/package.nix
index f5aa37186d5b..ed8e32743db7 100644
--- a/pkgs/by-name/ro/roomeqwizard/package.nix
+++ b/pkgs/by-name/ro/roomeqwizard/package.nix
@@ -118,7 +118,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = platforms.all;
     maintainers = with maintainers; [
-      orivej
       zaninime
     ];
     description = "Room Acoustics Software";
diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 3671fa7e321e..f9d701b5dbb8 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/aws/s2n-tls";
     license = licenses.asl20;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index 59a13582aabc..8622993bfc3d 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -101,7 +101,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      orivej
       rnhmjoj
     ];
   };
diff --git a/pkgs/by-name/se/seq66/package.nix b/pkgs/by-name/se/seq66/package.nix
index 0d0415ba25cb..b14acf5add26 100644
--- a/pkgs/by-name/se/seq66/package.nix
+++ b/pkgs/by-name/se/seq66/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/ahlstromcj/seq66";
     description = "Loop based midi sequencer with Qt GUI derived from seq24 and sequencer64";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "qseq66";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/se/serf/package.nix b/pkgs/by-name/se/serf/package.nix
index 923e1c2a04bf..a67efdfe08d8 100644
--- a/pkgs/by-name/se/serf/package.nix
+++ b/pkgs/by-name/se/serf/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
     homepage = "https://serf.apache.org/";
     license = licenses.asl20;
     maintainers = with maintainers; [
-      orivej
       raskin
     ];
     platforms = platforms.linux ++ platforms.darwin;
diff --git a/pkgs/by-name/sl/slirp4netns/package.nix b/pkgs/by-name/sl/slirp4netns/package.nix
index 1b226420b85b..7a29795d02d8 100644
--- a/pkgs/by-name/sl/slirp4netns/package.nix
+++ b/pkgs/by-name/sl/slirp4netns/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rootless-containers/slirp4netns";
     description = "User-mode networking for unprivileged network namespaces";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     teams = [ teams.podman ];
     platforms = platforms.linux;
     mainProgram = "slirp4netns";
diff --git a/pkgs/by-name/sm/smpeg2/package.nix b/pkgs/by-name/sm/smpeg2/package.nix
index ad1912931c3e..acd13baee025 100644
--- a/pkgs/by-name/sm/smpeg2/package.nix
+++ b/pkgs/by-name/sm/smpeg2/package.nix
@@ -53,6 +53,6 @@ stdenv.mkDerivation {
     description = "SDL2 MPEG Player Library";
     license = licenses.lgpl2;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/so/solfege/package.nix b/pkgs/by-name/so/solfege/package.nix
index 6098a00ac197..44cdd4109d63 100644
--- a/pkgs/by-name/so/solfege/package.nix
+++ b/pkgs/by-name/so/solfege/package.nix
@@ -109,7 +109,6 @@ python3Packages.buildPythonApplication rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       bjornfor
-      orivej
       anthonyroussel
     ];
     mainProgram = "solfege";
diff --git a/pkgs/by-name/so/sonivox/package.nix b/pkgs/by-name/so/sonivox/package.nix
index b2ddbd4deed3..2ab260f90723 100644
--- a/pkgs/by-name/so/sonivox/package.nix
+++ b/pkgs/by-name/so/sonivox/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/pedrolcl/sonivox";
     description = "MIDI synthesizer library";
     license = licenses.asl20;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/so/soundtouch/package.nix b/pkgs/by-name/so/soundtouch/package.nix
index 1a49385a51c6..b463a55ebd9f 100644
--- a/pkgs/by-name/so/soundtouch/package.nix
+++ b/pkgs/by-name/so/soundtouch/package.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     description = "Program and library for changing the tempo, pitch and playback rate of audio";
     homepage = "https://www.surina.net/soundtouch/";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "soundstretch";
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/sp/spdk/package.nix b/pkgs/by-name/sp/spdk/package.nix
index 20abc59efc7d..f5abd71a7694 100644
--- a/pkgs/by-name/sp/spdk/package.nix
+++ b/pkgs/by-name/sp/spdk/package.nix
@@ -173,6 +173,6 @@ stdenv.mkDerivation rec {
     homepage = "https://spdk.io/";
     license = licenses.bsd3;
     platforms = [ "x86_64-linux" ];
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/su/surge-XT/package.nix b/pkgs/by-name/su/surge-XT/package.nix
index bed5df8bc456..d3696a4ef133 100644
--- a/pkgs/by-name/su/surge-XT/package.nix
+++ b/pkgs/by-name/su/surge-XT/package.nix
@@ -101,7 +101,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       magnetophon
-      orivej
       mrtnvgr
     ];
   };
diff --git a/pkgs/by-name/su/surge/package.nix b/pkgs/by-name/su/surge/package.nix
index af14e136c846..48a28452d0b8 100644
--- a/pkgs/by-name/su/surge/package.nix
+++ b/pkgs/by-name/su/surge/package.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       magnetophon
-      orivej
     ];
   };
 })
diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
index b247de5da3e2..9c40aaa08606 100644
--- a/pkgs/by-name/sw/swig/package.nix
+++ b/pkgs/by-name/sw/swig/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://swig.org/";
     # Different types of licenses available: https://www.swig.org/Release/LICENSE .
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     mainProgram = "swig";
     platforms = with lib.platforms; linux ++ darwin;
   };
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index f800e909f860..5f9b105f6d4a 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation rec {
     license = licenses.unfree;
     maintainers = with maintainers; [
       husjon
-      orivej
     ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ToneLib-GFX";
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index 33a0ec630f96..fc82137a34ad 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     homepage = "https://tonelib.net/tl-noisereducer.html";
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
     mainProgram = "ToneLib-NoiseReducer";
   };
diff --git a/pkgs/by-name/to/tony/package.nix b/pkgs/by-name/to/tony/package.nix
index d2a8d6abd115..c09b1809b988 100644
--- a/pkgs/by-name/to/tony/package.nix
+++ b/pkgs/by-name/to/tony/package.nix
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "tony";
     homepage = "https://www.sonicvisualiser.org/tony/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/tu/tunefish/package.nix b/pkgs/by-name/tu/tunefish/package.nix
index ae8cc6bd3f27..e3bb1b9fd606 100644
--- a/pkgs/by-name/tu/tunefish/package.nix
+++ b/pkgs/by-name/tu/tunefish/package.nix
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://tunefish-synth.com/";
     description = "Virtual analog synthesizer LV2 plugin";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/un/unifdef/package.nix b/pkgs/by-name/un/unifdef/package.nix
index ac4c84e882fe..278f07002201 100644
--- a/pkgs/by-name/un/unifdef/package.nix
+++ b/pkgs/by-name/un/unifdef/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Selectively remove C preprocessor conditionals";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/un/unionfs-fuse/package.nix b/pkgs/by-name/un/unionfs-fuse/package.nix
index 0e4fea8692ec..4f1859ba1f97 100644
--- a/pkgs/by-name/un/unionfs-fuse/package.nix
+++ b/pkgs/by-name/un/unionfs-fuse/package.nix
@@ -59,6 +59,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rpodgorny/unionfs-fuse";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ve/verbiste/package.nix b/pkgs/by-name/ve/verbiste/package.nix
index 146951e744b9..a579468c2f2d 100644
--- a/pkgs/by-name/ve/verbiste/package.nix
+++ b/pkgs/by-name/ve/verbiste/package.nix
@@ -30,6 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "French and Italian verb conjugator";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/vi/video-compare/package.nix b/pkgs/by-name/vi/video-compare/package.nix
index a1c2563ea447..16d676842b5a 100644
--- a/pkgs/by-name/vi/video-compare/package.nix
+++ b/pkgs/by-name/vi/video-compare/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/pixop/video-compare";
     description = "Split screen video comparison tool";
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Only;
     mainProgram = "video-compare";
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/vm/vmpk/package.nix b/pkgs/by-name/vm/vmpk/package.nix
index 3804ea818abf..e690b3197e3c 100644
--- a/pkgs/by-name/vm/vmpk/package.nix
+++ b/pkgs/by-name/vm/vmpk/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     mainProgram = "vmpk";
     homepage = "http://vmpk.sourceforge.net/";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/wc/wcc/package.nix b/pkgs/by-name/wc/wcc/package.nix
index e4e49906cc0b..c3e8d8911a35 100644
--- a/pkgs/by-name/wc/wcc/package.nix
+++ b/pkgs/by-name/wc/wcc/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     maintainers = with lib.maintainers; [
-      orivej
       DieracDelta
     ];
   };
diff --git a/pkgs/by-name/x4/x42-avldrums/package.nix b/pkgs/by-name/x4/x42-avldrums/package.nix
index e89ba0b2dcbe..217c197ef016 100644
--- a/pkgs/by-name/x4/x42-avldrums/package.nix
+++ b/pkgs/by-name/x4/x42-avldrums/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation rec {
     homepage = "https://x42-plugins.com/x42/x42-avldrums";
     maintainers = with maintainers; [
       magnetophon
-      orivej
     ];
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
diff --git a/pkgs/by-name/x4/x42-gmsynth/package.nix b/pkgs/by-name/x4/x42-gmsynth/package.nix
index 4c8dec54e04a..75d7a0f3a3f9 100644
--- a/pkgs/by-name/x4/x42-gmsynth/package.nix
+++ b/pkgs/by-name/x4/x42-gmsynth/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     broken = (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
     description = "Chris Colins' General User soundfont player LV2 plugin";
     homepage = "https://x42-plugins.com/x42/x42-gmsynth";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/x4/x42-plugins/package.nix b/pkgs/by-name/x4/x42-plugins/package.nix
index 6b43f0f9dea8..f09663967b22 100644
--- a/pkgs/by-name/x4/x42-plugins/package.nix
+++ b/pkgs/by-name/x4/x42-plugins/package.nix
@@ -68,7 +68,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/x42/x42-plugins";
     maintainers = with maintainers; [
       magnetophon
-      orivej
     ];
     license = licenses.gpl2;
     platforms = [
diff --git a/pkgs/by-name/xx/xxHash/package.nix b/pkgs/by-name/xx/xxHash/package.nix
index 684af9642b1b..887b2b39dd5b 100644
--- a/pkgs/by-name/xx/xxHash/package.nix
+++ b/pkgs/by-name/xx/xxHash/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
       gpl2
     ];
     mainProgram = "xxhsum";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.all;
     pkgConfigModules = [
       "libxxhash"
diff --git a/pkgs/by-name/ys/ysfx/package.nix b/pkgs/by-name/ys/ysfx/package.nix
index 606cc37a1580..b1b2c6e2714d 100644
--- a/pkgs/by-name/ys/ysfx/package.nix
+++ b/pkgs/by-name/ys/ysfx/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     description = "Hosting library for JSFX";
     homepage = "https://github.com/jpcima/ysfx";
     license = licenses.asl20;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/zi/zita-ajbridge/package.nix b/pkgs/by-name/zi/zita-ajbridge/package.nix
index bc69c540bbdb..334533b3c0b3 100644
--- a/pkgs/by-name/zi/zita-ajbridge/package.nix
+++ b/pkgs/by-name/zi/zita-ajbridge/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Connect additional ALSA devices to JACK";
     homepage = "http://kokkinizita.linuxaudio.org/linuxaudio/index.html";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/zi/zita-at1/package.nix b/pkgs/by-name/zi/zita-at1/package.nix
index 4f87f23d484b..5f378fd95e3f 100644
--- a/pkgs/by-name/zi/zita-at1/package.nix
+++ b/pkgs/by-name/zi/zita-at1/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     description = "Autotuner Jack application to correct the pitch of vocal tracks";
     homepage = "https://kokkinizita.linuxaudio.org/linuxaudio/index.html";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
     mainProgram = "zita-at1";
   };
diff --git a/pkgs/development/compilers/fasm/bin.nix b/pkgs/development/compilers/fasm/bin.nix
index d7d83405a5fe..2b496cfb1fa4 100644
--- a/pkgs/development/compilers/fasm/bin.nix
+++ b/pkgs/development/compilers/fasm/bin.nix
@@ -26,7 +26,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://flatassembler.net/download.php";
     license = lib.licenses.bsd2;
     mainProgram = "fasm";
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
diff --git a/pkgs/development/cuda-modules/packages/nccl.nix b/pkgs/development/cuda-modules/packages/nccl.nix
index ea5fa5e589a7..51a4399099ca 100644
--- a/pkgs/development/cuda-modules/packages/nccl.nix
+++ b/pkgs/development/cuda-modules/packages/nccl.nix
@@ -163,7 +163,6 @@ backendStdenv.mkDerivation (finalAttrs: {
     badPlatforms = _mkMetaBadPlatforms finalAttrs;
     maintainers = with maintainers; [
       mdaiter
-      orivej
     ];
     teams = [ teams.cuda ];
   };
diff --git a/pkgs/development/libraries/libunwind/default.nix b/pkgs/development/libraries/libunwind/default.nix
index 77318e8e14d0..0062de9b5045 100644
--- a/pkgs/development/libraries/libunwind/default.nix
+++ b/pkgs/development/libraries/libunwind/default.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     homepage = "https://www.nongnu.org/libunwind";
     description = "Portable and efficient API to determine the call-chain of a program";
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     pkgConfigModules = [
       "libunwind"
       "libunwind-coredump"
diff --git a/pkgs/development/python-modules/bokeh/default.nix b/pkgs/development/python-modules/bokeh/default.nix
index 73474c854bb0..adece7d86590 100644
--- a/pkgs/development/python-modules/bokeh/default.nix
+++ b/pkgs/development/python-modules/bokeh/default.nix
@@ -122,6 +122,6 @@ buildPythonPackage rec {
     mainProgram = "bokeh";
     homepage = "https://github.com/bokeh/bokeh";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/libsavitar/default.nix b/pkgs/development/python-modules/libsavitar/default.nix
index 7ccfe8052faf..f4e015aebf28 100644
--- a/pkgs/development/python-modules/libsavitar/default.nix
+++ b/pkgs/development/python-modules/libsavitar/default.nix
@@ -45,6 +45,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Ultimaker/libSavitar";
     license = lib.licenses.lgpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pebble/default.nix b/pkgs/development/python-modules/pebble/default.nix
index 45f6677ea956..87d05f376c5f 100644
--- a/pkgs/development/python-modules/pebble/default.nix
+++ b/pkgs/development/python-modules/pebble/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/noxdafox/pebble";
     changelog = "https://github.com/noxdafox/pebble/releases/tag/${src.tag}";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/yappi/default.nix b/pkgs/development/python-modules/yappi/default.nix
index 3590f22ba67a..482b8252d0f8 100644
--- a/pkgs/development/python-modules/yappi/default.nix
+++ b/pkgs/development/python-modules/yappi/default.nix
@@ -41,6 +41,6 @@ buildPythonPackage rec {
     mainProgram = "yappi";
     homepage = "https://github.com/sumerc/yappi";
     license = licenses.mit;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/misc/cvise/default.nix b/pkgs/development/tools/misc/cvise/default.nix
index bddf56345a9c..5fb507488c55 100644
--- a/pkgs/development/tools/misc/cvise/default.nix
+++ b/pkgs/development/tools/misc/cvise/default.nix
@@ -94,7 +94,7 @@ buildPythonApplication rec {
     homepage = "https://github.com/marxin/cvise";
     description = "Super-parallel Python port of C-Reduce";
     license = licenses.ncsa;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/servers/sql/mysql/8.0.x.nix b/pkgs/servers/sql/mysql/8.0.x.nix
index 9b158fad46d6..41c67e77983d 100644
--- a/pkgs/servers/sql/mysql/8.0.x.nix
+++ b/pkgs/servers/sql/mysql/8.0.x.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.mysql.com/";
     description = "World's most popular open source database";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     platforms = platforms.unix;
   };
 })
diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
index 83def1dd150f..e6c850bbd083 100644
--- a/pkgs/tools/compression/zstd/default.nix
+++ b/pkgs/tools/compression/zstd/default.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = with licenses; [ bsd3 ]; # Or, at your opinion, GPL-2.0-only.
     mainProgram = "zstd";
     platforms = platforms.all;
-    maintainers = with maintainers; [ orivej ];
+    maintainers = [ ];
     pkgConfigModules = [ "libzstd" ];
   };
 })
diff --git a/pkgs/tools/networking/mtr/default.nix b/pkgs/tools/networking/mtr/default.nix
index 78f46bcd7940..7f7e1ab9f5ae 100644
--- a/pkgs/tools/networking/mtr/default.nix
+++ b/pkgs/tools/networking/mtr/default.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Only;
     maintainers = with maintainers; [
       koral
-      orivej
       raskin
       globin
       ryan4yin
