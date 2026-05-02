From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop dit7ya
Date: Sat, 02 May 2026 19:41:49 +0000
Message-ID: <515947.patch.5e75181628a4@nixpkgs.nixlore.dev>
In-Reply-To: <515947@nixpkgs.nixlore.dev>
References: <515947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515947/commits/5e75181628a4ac685c3fda452d081a45c796ca65
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ci/OWNERS                                                   | 2 +-
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/modules/services/security/authelia.nix                | 1 -
 pkgs/by-name/ap/apx/package.nix                             | 1 -
 pkgs/by-name/au/authelia/package.nix                        | 1 -
 pkgs/by-name/au/autotiling-rs/package.nix                   | 2 +-
 pkgs/by-name/bo/boa/package.nix                             | 2 +-
 pkgs/by-name/bo/bonk/package.nix                            | 2 +-
 pkgs/by-name/bo/boxxy/package.nix                           | 3 +--
 pkgs/by-name/br/brev-cli/package.nix                        | 2 +-
 pkgs/by-name/bw/bws/package.nix                             | 2 +-
 pkgs/by-name/ca/calcure/package.nix                         | 2 +-
 pkgs/by-name/ca/cargo-tauri/package.nix                     | 1 -
 pkgs/by-name/cd/cdxgen/package.nix                          | 1 -
 pkgs/by-name/cl/clapboard/package.nix                       | 1 -
 pkgs/by-name/cl/clipboard-jh/package.nix                    | 2 +-
 pkgs/by-name/cl/cliphist/package.nix                        | 2 +-
 pkgs/by-name/co/codux/package.nix                           | 1 -
 pkgs/by-name/co/container2wasm/package.nix                  | 2 +-
 pkgs/by-name/d2/d2/package.nix                              | 1 -
 pkgs/by-name/db/dblab/package.nix                           | 2 +-
 pkgs/by-name/dn/dnglab/package.nix                          | 2 +-
 pkgs/by-name/do/dotool/package.nix                          | 2 +-
 pkgs/by-name/ea/easeprobe/package.nix                       | 2 +-
 pkgs/by-name/eg/ego/package.nix                             | 1 -
 pkgs/by-name/fe/ferretdb/package.nix                        | 1 -
 pkgs/by-name/fu/fuc/package.nix                             | 2 +-
 pkgs/by-name/gt/gtklock/package.nix                         | 1 -
 pkgs/by-name/hu/hunt/package.nix                            | 2 +-
 pkgs/by-name/hu/husky/package.nix                           | 2 +-
 pkgs/by-name/im/immudb/package.nix                          | 2 +-
 pkgs/by-name/in/invoice/package.nix                         | 2 +-
 pkgs/by-name/ja/jay/package.nix                             | 2 +-
 pkgs/by-name/jo/jot/package.nix                             | 2 +-
 pkgs/by-name/jq/jqp/package.nix                             | 2 +-
 pkgs/by-name/ju/juicefs/package.nix                         | 2 +-
 pkgs/by-name/ka/katana/package.nix                          | 2 +-
 pkgs/by-name/ke/keymapper/package.nix                       | 3 +--
 pkgs/by-name/kr/kraft/package.nix                           | 1 -
 pkgs/by-name/li/litefs/package.nix                          | 2 +-
 pkgs/by-name/ll/llama-cpp/package.nix                       | 1 -
 pkgs/by-name/mi/microbin/package.nix                        | 3 +--
 pkgs/by-name/mo/mockoon/package.nix                         | 2 +-
 pkgs/by-name/mo/mods/package.nix                            | 1 -
 pkgs/by-name/mo/motrix/package.nix                          | 2 +-
 pkgs/by-name/mo/mox/package.nix                             | 1 -
 pkgs/by-name/mu/murex/package.nix                           | 1 -
 pkgs/by-name/mw/mw/package.nix                              | 2 +-
 pkgs/by-name/na/narrowlink/package.nix                      | 2 +-
 pkgs/by-name/nw/nwg-dock/package.nix                        | 2 +-
 pkgs/by-name/oc/oculante/package.nix                        | 3 +--
 pkgs/by-name/ol/ollama/package.nix                          | 1 -
 pkgs/by-name/on/onetun/package.nix                          | 2 +-
 pkgs/by-name/op/ops/package.nix                             | 2 +-
 pkgs/by-name/pa/pairdrop/package.nix                        | 1 -
 pkgs/by-name/ph/photofield/package.nix                      | 2 +-
 pkgs/by-name/po/pocketbase/package.nix                      | 1 -
 pkgs/by-name/pq/pql/package.nix                             | 2 +-
 pkgs/by-name/pr/prqlc/package.nix                           | 2 +-
 pkgs/by-name/qd/qdrant/package.nix                          | 1 -
 pkgs/by-name/ra/rathole/package.nix                         | 1 -
 pkgs/by-name/re/replibyte/package.nix                       | 2 +-
 pkgs/by-name/re/requestly/package.nix                       | 2 +-
 pkgs/by-name/rm/rmw/package.nix                             | 2 +-
 pkgs/by-name/ro/rofi-rbw/package.nix                        | 1 -
 pkgs/by-name/rq/rqlite/package.nix                          | 2 +-
 pkgs/by-name/sc/screen-pipe/package.nix                     | 2 +-
 pkgs/by-name/sf/sfz/package.nix                             | 2 +-
 pkgs/by-name/sp/spotify-player/package.nix                  | 1 -
 pkgs/by-name/sq/sqld/package.nix                            | 2 +-
 pkgs/by-name/sq/sqlpage/package.nix                         | 2 +-
 pkgs/by-name/st/stable-diffusion-cpp/package.nix            | 1 -
 pkgs/by-name/sw/swc/package.nix                             | 1 -
 pkgs/by-name/ta/tailspin/package.nix                        | 2 +-
 pkgs/by-name/ta/tarantool/package.nix                       | 2 +-
 pkgs/by-name/te/terramate/package.nix                       | 1 -
 pkgs/by-name/to/toast/package.nix                           | 2 +-
 pkgs/by-name/tr/tran/package.nix                            | 2 +-
 pkgs/by-name/tr/tridactyl-native/package.nix                | 1 -
 pkgs/by-name/tu/tuc/package.nix                             | 2 +-
 pkgs/by-name/tu/tunwg/package.nix                           | 2 +-
 pkgs/by-name/vi/virter/package.nix                          | 2 +-
 pkgs/by-name/vt/vt-cli/package.nix                          | 2 +-
 pkgs/by-name/wa/wasmedge/package.nix                        | 2 +-
 pkgs/by-name/wa/wasmi/package.nix                           | 2 +-
 pkgs/by-name/wa/waylevel/package.nix                        | 2 +-
 pkgs/by-name/wa/waylogout/package.nix                       | 2 +-
 pkgs/by-name/wa/wayshot/package.nix                         | 1 -
 pkgs/by-name/we/weaviate/package.nix                        | 2 +-
 pkgs/by-name/wh/whisper-cpp/package.nix                     | 1 -
 pkgs/by-name/wi/windmill/package.nix                        | 1 -
 pkgs/by-name/xp/xplorer/package.nix                         | 2 +-
 pkgs/by-name/ze/zed/package.nix                             | 1 -
 pkgs/by-name/zf/zf/package.nix                              | 1 -
 pkgs/by-name/zi/zincsearch/package.nix                      | 2 +-
 pkgs/by-name/zi/zine/package.nix                            | 3 +--
 pkgs/development/python-modules/easyocr/default.nix         | 2 +-
 .../python-modules/sentence-transformers/default.nix        | 2 +-
 98 files changed, 65 insertions(+), 108 deletions(-)

diff --git a/ci/OWNERS b/ci/OWNERS
index dbe5e829bb59..2c0f70b41ec2 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -505,7 +505,7 @@ pkgs/development/interpreters/elixir/   @NixOS/beam
 pkgs/development/interpreters/lfe/      @NixOS/beam
 
 # Authelia
-pkgs/by-name/au/authelia/ @06kellyjac @dit7ya @nicomem
+pkgs/by-name/au/authelia/ @06kellyjac @nicomem
 
 # OctoDNS
 pkgs/by-name/oc/octodns/ @anthonyroussel
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 065c165477ee..9e172781773c 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6982,12 +6982,6 @@
     githubId = 40633781;
     name = "Sergei S.";
   };
-  dit7ya = {
-    email = "7rat13@gmail.com";
-    github = "dit7ya";
-    githubId = 14034137;
-    name = "Mostly Void";
-  };
   ditsuke = {
     name = "Tushar";
     email = "hello@ditsuke.com";
diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
index 57f436c5443e..f8bcc4bb15b9 100644
--- a/nixos/modules/services/security/authelia.nix
+++ b/nixos/modules/services/security/authelia.nix
@@ -490,7 +490,6 @@ in
 
   meta.maintainers = with lib.maintainers; [
     jk
-    dit7ya
     nicomem
     connor-grady
   ];
diff --git a/pkgs/by-name/ap/apx/package.nix b/pkgs/by-name/ap/apx/package.nix
index 96fd4b3a557b..b98643ae0100 100644
--- a/pkgs/by-name/ap/apx/package.nix
+++ b/pkgs/by-name/ap/apx/package.nix
@@ -116,7 +116,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/Vanilla-OS/apx/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      dit7ya
       chewblacka
       masrlinu
     ];
diff --git a/pkgs/by-name/au/authelia/package.nix b/pkgs/by-name/au/authelia/package.nix
index 280b70dffc73..3b51064cd4a7 100644
--- a/pkgs/by-name/au/authelia/package.nix
+++ b/pkgs/by-name/au/authelia/package.nix
@@ -118,7 +118,6 @@ buildGoModule (finalAttrs: {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       jk
-      dit7ya
       nicomem
     ];
     mainProgram = "authelia";
diff --git a/pkgs/by-name/au/autotiling-rs/package.nix b/pkgs/by-name/au/autotiling-rs/package.nix
index efe04c733cd3..c82b58a092ce 100644
--- a/pkgs/by-name/au/autotiling-rs/package.nix
+++ b/pkgs/by-name/au/autotiling-rs/package.nix
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/ammgws/autotiling-rs";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "autotiling-rs";
   };
 })
diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index a246877315c0..2022be0563db 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -48,6 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit # or
       unlicense
     ];
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/bo/bonk/package.nix b/pkgs/by-name/bo/bonk/package.nix
index f3f1fb773add..61a93d2aa0e9 100644
--- a/pkgs/by-name/bo/bonk/package.nix
+++ b/pkgs/by-name/bo/bonk/package.nix
@@ -22,6 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/elliot40404/bonk";
     license = lib.licenses.mit;
     mainProgram = "bonk";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/bo/boxxy/package.nix b/pkgs/by-name/bo/boxxy/package.nix
index d6b71a9aef09..e09055d12884 100644
--- a/pkgs/by-name/bo/boxxy/package.nix
+++ b/pkgs/by-name/bo/boxxy/package.nix
@@ -36,8 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Puts bad Linux applications in a box with only their files";
     homepage = "https://github.com/queer/boxxy";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      dit7ya
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
     broken = stdenv.hostPlatform.isAarch64;
diff --git a/pkgs/by-name/br/brev-cli/package.nix b/pkgs/by-name/br/brev-cli/package.nix
index a2209ffce5ff..c31abfdad1a6 100644
--- a/pkgs/by-name/br/brev-cli/package.nix
+++ b/pkgs/by-name/br/brev-cli/package.nix
@@ -36,6 +36,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/brevdev/brev-cli";
     changelog = "https://github.com/brevdev/brev-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/bw/bws/package.nix b/pkgs/by-name/bw/bws/package.nix
index 0b2dcfce459c..7811875b3f81 100644
--- a/pkgs/by-name/bw/bws/package.nix
+++ b/pkgs/by-name/bw/bws/package.nix
@@ -67,6 +67,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://bitwarden.com/help/secrets-manager-cli/";
     license = lib.licenses.unfree; # BITWARDEN SOFTWARE DEVELOPMENT KIT LICENSE AGREEMENT
     mainProgram = "bws";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ca/calcure/package.nix b/pkgs/by-name/ca/calcure/package.nix
index eef81eb5c868..0c2d3cf21983 100644
--- a/pkgs/by-name/ca/calcure/package.nix
+++ b/pkgs/by-name/ca/calcure/package.nix
@@ -37,6 +37,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/anufrievroman/calcure";
     changelog = "https://github.com/anufrievroman/calcure/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ca/cargo-tauri/package.nix b/pkgs/by-name/ca/cargo-tauri/package.nix
index 9f92cc247530..0d55579b0272 100644
--- a/pkgs/by-name/ca/cargo-tauri/package.nix
+++ b/pkgs/by-name/ca/cargo-tauri/package.nix
@@ -86,7 +86,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     maintainers = with lib.maintainers; [
-      dit7ya
       getchoo
       happysalada
     ];
diff --git a/pkgs/by-name/cd/cdxgen/package.nix b/pkgs/by-name/cd/cdxgen/package.nix
index 373117ca1957..24a15b7a8cb4 100644
--- a/pkgs/by-name/cd/cdxgen/package.nix
+++ b/pkgs/by-name/cd/cdxgen/package.nix
@@ -70,7 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/CycloneDX/cdxgen";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       quincepie
     ];
   };
diff --git a/pkgs/by-name/cl/clapboard/package.nix b/pkgs/by-name/cl/clapboard/package.nix
index ed14ee77ce72..801af525097e 100644
--- a/pkgs/by-name/cl/clapboard/package.nix
+++ b/pkgs/by-name/cl/clapboard/package.nix
@@ -22,7 +22,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/bjesus/clapboard";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       bjesus
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/cl/clipboard-jh/package.nix b/pkgs/by-name/cl/clipboard-jh/package.nix
index 1237eb9139ac..b2acf91064f2 100644
--- a/pkgs/by-name/cl/clipboard-jh/package.nix
+++ b/pkgs/by-name/cl/clipboard-jh/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Cut, copy, and paste anything, anywhere, all from the terminal";
     homepage = "https://github.com/Slackadays/clipboard";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "cb";
   };
diff --git a/pkgs/by-name/cl/cliphist/package.nix b/pkgs/by-name/cl/cliphist/package.nix
index 646c2b1d9c21..583912d7d693 100644
--- a/pkgs/by-name/cl/cliphist/package.nix
+++ b/pkgs/by-name/cl/cliphist/package.nix
@@ -34,7 +34,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/sentriz/cliphist";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "cliphist";
   };
 })
diff --git a/pkgs/by-name/co/codux/package.nix b/pkgs/by-name/co/codux/package.nix
index b7bca77b035b..2093d0afc901 100644
--- a/pkgs/by-name/co/codux/package.nix
+++ b/pkgs/by-name/co/codux/package.nix
@@ -31,7 +31,6 @@ appimageTools.wrapType2 {
     license = lib.licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
-      dit7ya
       kashw2
     ];
     mainProgram = "codux";
diff --git a/pkgs/by-name/co/container2wasm/package.nix b/pkgs/by-name/co/container2wasm/package.nix
index 697b4b815a09..e0d933fbdecd 100644
--- a/pkgs/by-name/co/container2wasm/package.nix
+++ b/pkgs/by-name/co/container2wasm/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/container2wasm/container2wasm";
     changelog = "https://github.com/container2wasm/container2wasm/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "c2w";
   };
 })
diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
index b25e34befeda..2083939d66aa 100644
--- a/pkgs/by-name/d2/d2/package.nix
+++ b/pkgs/by-name/d2/d2/package.nix
@@ -71,7 +71,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/terrastruct/d2/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       kashw2
     ];
   };
diff --git a/pkgs/by-name/db/dblab/package.nix b/pkgs/by-name/db/dblab/package.nix
index 8d2687b74fbe..957436713f42 100644
--- a/pkgs/by-name/db/dblab/package.nix
+++ b/pkgs/by-name/db/dblab/package.nix
@@ -26,6 +26,6 @@ buildGoModule (finalAttrs: {
     description = "Database client every command line junkie deserves";
     homepage = "https://github.com/danvergara/dblab";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/dn/dnglab/package.nix b/pkgs/by-name/dn/dnglab/package.nix
index f6c5a10f6a30..bf5b6489bfa9 100644
--- a/pkgs/by-name/dn/dnglab/package.nix
+++ b/pkgs/by-name/dn/dnglab/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Camera RAW to DNG file format converter";
     homepage = "https://github.com/dnglab/dnglab";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "dnglab";
   };
 })
diff --git a/pkgs/by-name/do/dotool/package.nix b/pkgs/by-name/do/dotool/package.nix
index dc3c007c99e7..837c0dc44c40 100644
--- a/pkgs/by-name/do/dotool/package.nix
+++ b/pkgs/by-name/do/dotool/package.nix
@@ -54,6 +54,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://git.sr.ht/~geb/dotool";
     changelog = "https://git.sr.ht/~geb/dotool/tree/${finalAttrs.version}/item/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ea/easeprobe/package.nix b/pkgs/by-name/ea/easeprobe/package.nix
index 67dc488f3c89..b3d743f7f221 100644
--- a/pkgs/by-name/ea/easeprobe/package.nix
+++ b/pkgs/by-name/ea/easeprobe/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     description = "Simple, standalone, and lightweight tool that can do health/status checking, written in Go";
     homepage = "https://github.com/megaease/easeprobe";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "easeprobe";
   };
 })
diff --git a/pkgs/by-name/eg/ego/package.nix b/pkgs/by-name/eg/ego/package.nix
index bf8febe5d4aa..8088aad67749 100644
--- a/pkgs/by-name/eg/ego/package.nix
+++ b/pkgs/by-name/eg/ego/package.nix
@@ -48,7 +48,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/intgr/ego";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       mio
     ];
     mainProgram = "ego";
diff --git a/pkgs/by-name/fe/ferretdb/package.nix b/pkgs/by-name/fe/ferretdb/package.nix
index 0ee90dac7fad..8bb295bcdb0c 100644
--- a/pkgs/by-name/fe/ferretdb/package.nix
+++ b/pkgs/by-name/fe/ferretdb/package.nix
@@ -44,7 +44,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://www.ferretdb.com/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       noisersup
       julienmalka
     ];
diff --git a/pkgs/by-name/fu/fuc/package.nix b/pkgs/by-name/fu/fuc/package.nix
index bb6632c0f710..e06fb465092b 100644
--- a/pkgs/by-name/fu/fuc/package.nix
+++ b/pkgs/by-name/fu/fuc/package.nix
@@ -39,6 +39,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Modern, performance focused unix commands";
     homepage = "https://github.com/SUPERCILEX/fuc";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
index ff3369c1ebbf..1023ecefc11e 100644
--- a/pkgs/by-name/gt/gtklock/package.nix
+++ b/pkgs/by-name/gt/gtklock/package.nix
@@ -65,7 +65,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/jovanlanik/gtklock";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
-      dit7ya
       aleksana
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/hu/hunt/package.nix b/pkgs/by-name/hu/hunt/package.nix
index bd1e21370302..cc669f3e3c22 100644
--- a/pkgs/by-name/hu/hunt/package.nix
+++ b/pkgs/by-name/hu/hunt/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Simplified Find command made with Rust";
     homepage = "https://github.com/LyonSyonII/hunt-rs";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "hunt";
   };
 })
diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
index b83b28763ab9..e97d02d42084 100644
--- a/pkgs/by-name/hu/husky/package.nix
+++ b/pkgs/by-name/hu/husky/package.nix
@@ -23,6 +23,6 @@ buildNpmPackage rec {
     homepage = "https://github.com/typicode/husky";
     changelog = "https://github.com/typicode/husky/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/im/immudb/package.nix b/pkgs/by-name/im/immudb/package.nix
index d42f06d416dc..f1e57c3a2537 100644
--- a/pkgs/by-name/im/immudb/package.nix
+++ b/pkgs/by-name/im/immudb/package.nix
@@ -67,6 +67,6 @@ buildGoModule (finalAttrs: {
     description = "Immutable database based on zero trust, SQL and Key-Value, tamperproof, data change history";
     homepage = "https://github.com/codenotary/immudb";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/in/invoice/package.nix b/pkgs/by-name/in/invoice/package.nix
index 0612b0de7c95..3c7c4fcd9615 100644
--- a/pkgs/by-name/in/invoice/package.nix
+++ b/pkgs/by-name/in/invoice/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Command line invoice generator";
     homepage = "https://github.com/maaslalani/invoice";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "invoice";
   };
 })
diff --git a/pkgs/by-name/ja/jay/package.nix b/pkgs/by-name/ja/jay/package.nix
index 3c5c823d5eaa..3a05c1a848ac 100644
--- a/pkgs/by-name/ja/jay/package.nix
+++ b/pkgs/by-name/ja/jay/package.nix
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/mahkoh/jay";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "jay";
   };
 })
diff --git a/pkgs/by-name/jo/jot/package.nix b/pkgs/by-name/jo/jot/package.nix
index c981e07b66ba..3d1b530ac890 100644
--- a/pkgs/by-name/jo/jot/package.nix
+++ b/pkgs/by-name/jo/jot/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rapid note management for the terminal";
     homepage = "https://github.com/shashwatah/jot";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "jt";
   };
 })
diff --git a/pkgs/by-name/jq/jqp/package.nix b/pkgs/by-name/jq/jqp/package.nix
index c0bf32975d65..d38698228b97 100644
--- a/pkgs/by-name/jq/jqp/package.nix
+++ b/pkgs/by-name/jq/jqp/package.nix
@@ -24,6 +24,6 @@ buildGoModule (finalAttrs: {
     mainProgram = "jqp";
     homepage = "https://github.com/noahgorstein/jqp";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ju/juicefs/package.nix b/pkgs/by-name/ju/juicefs/package.nix
index 66f607a23c17..9eaf371a70fb 100644
--- a/pkgs/by-name/ju/juicefs/package.nix
+++ b/pkgs/by-name/ju/juicefs/package.nix
@@ -35,6 +35,6 @@ buildGoModule (finalAttrs: {
     description = "Distributed POSIX file system built on top of Redis and S3";
     homepage = "https://www.juicefs.com/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ka/katana/package.nix b/pkgs/by-name/ka/katana/package.nix
index e816dc9aed59..53fd3cffc4ae 100644
--- a/pkgs/by-name/ka/katana/package.nix
+++ b/pkgs/by-name/ka/katana/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/projectdiscovery/katana";
     changelog = "https://github.com/projectdiscovery/katana/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "katana";
   };
 })
diff --git a/pkgs/by-name/ke/keymapper/package.nix b/pkgs/by-name/ke/keymapper/package.nix
index 3038e31e864b..79d786145ee4 100644
--- a/pkgs/by-name/ke/keymapper/package.nix
+++ b/pkgs/by-name/ke/keymapper/package.nix
@@ -47,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/houmain/keymapper";
     license = lib.licenses.gpl3Only;
     mainProgram = "keymapper";
-    maintainers = with lib.maintainers; [
-      dit7ya
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/kr/kraft/package.nix b/pkgs/by-name/kr/kraft/package.nix
index 6c5f588ec96d..263bdc6b6e1c 100644
--- a/pkgs/by-name/kr/kraft/package.nix
+++ b/pkgs/by-name/kr/kraft/package.nix
@@ -101,7 +101,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/unikraft/kraftkit";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      dit7ya
       cloudripper
     ];
     mainProgram = "kraft";
diff --git a/pkgs/by-name/li/litefs/package.nix b/pkgs/by-name/li/litefs/package.nix
index d3d97403663f..ff45c76eedae 100644
--- a/pkgs/by-name/li/litefs/package.nix
+++ b/pkgs/by-name/li/litefs/package.nix
@@ -39,7 +39,7 @@ buildGoModule (finalAttrs: {
     description = "FUSE-based file system for replicating SQLite databases across a cluster of machines";
     homepage = "https://github.com/superfly/litefs";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "litefs";
   };
 })
diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
index e54476e8784f..a533be7caf5e 100644
--- a/pkgs/by-name/ll/llama-cpp/package.nix
+++ b/pkgs/by-name/ll/llama-cpp/package.nix
@@ -212,7 +212,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     mainProgram = "llama";
     maintainers = with lib.maintainers; [
       booxter
-      dit7ya
       philiptaron
       xddxdd
       yuannan
diff --git a/pkgs/by-name/mi/microbin/package.nix b/pkgs/by-name/mi/microbin/package.nix
index c7427e4113d3..420b2973f629 100644
--- a/pkgs/by-name/mi/microbin/package.nix
+++ b/pkgs/by-name/mi/microbin/package.nix
@@ -78,8 +78,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/szabodanika/microbin";
     changelog = "https://github.com/szabodanika/microbin/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      dit7ya
+    maintainers = [
     ];
     mainProgram = "microbin";
   };
diff --git a/pkgs/by-name/mo/mockoon/package.nix b/pkgs/by-name/mo/mockoon/package.nix
index dcc92b2e8dc0..ea3155a85606 100644
--- a/pkgs/by-name/mo/mockoon/package.nix
+++ b/pkgs/by-name/mo/mockoon/package.nix
@@ -39,7 +39,7 @@ appimageTools.wrapType2 {
     homepage = "https://mockoon.com";
     changelog = "https://github.com/mockoon/mockoon/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "mockoon";
     platforms = [ "x86_64-linux" ];
   };
diff --git a/pkgs/by-name/mo/mods/package.nix b/pkgs/by-name/mo/mods/package.nix
index 34d96d91b44e..de00eade248d 100644
--- a/pkgs/by-name/mo/mods/package.nix
+++ b/pkgs/by-name/mo/mods/package.nix
@@ -75,7 +75,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/charmbracelet/mods";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       caarlos0
     ];
     mainProgram = "mods";
diff --git a/pkgs/by-name/mo/motrix/package.nix b/pkgs/by-name/mo/motrix/package.nix
index b414ffd25e05..bb197a6f2fe4 100644
--- a/pkgs/by-name/mo/motrix/package.nix
+++ b/pkgs/by-name/mo/motrix/package.nix
@@ -33,7 +33,7 @@ appimageTools.wrapType2 {
     license = lib.licenses.mit;
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "motrix";
   };
 }
diff --git a/pkgs/by-name/mo/mox/package.nix b/pkgs/by-name/mo/mox/package.nix
index bf9d26a53fdb..fe69e21852f5 100644
--- a/pkgs/by-name/mo/mox/package.nix
+++ b/pkgs/by-name/mo/mox/package.nix
@@ -36,7 +36,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/mjl-/mox";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       kotatsuyaki
     ];
     teams = with lib.teams; [ ngi ];
diff --git a/pkgs/by-name/mu/murex/package.nix b/pkgs/by-name/mu/murex/package.nix
index 2f7bc0768d6b..4f8daf74e993 100644
--- a/pkgs/by-name/mu/murex/package.nix
+++ b/pkgs/by-name/mu/murex/package.nix
@@ -25,7 +25,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://murex.rocks";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      dit7ya
       kashw2
     ];
   };
diff --git a/pkgs/by-name/mw/mw/package.nix b/pkgs/by-name/mw/mw/package.nix
index 1067116b2f97..368bc4a539be 100644
--- a/pkgs/by-name/mw/mw/package.nix
+++ b/pkgs/by-name/mw/mw/package.nix
@@ -32,6 +32,6 @@ buildNpmPackage rec {
       Markwhen is an interactive text-to-timeline tool. Write markdown-ish text and it gets converted into a nice looking cascading timeline.
     '';
     mainProgram = "mw";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/na/narrowlink/package.nix b/pkgs/by-name/na/narrowlink/package.nix
index f8b16b12d4da..e43f348bc711 100644
--- a/pkgs/by-name/na/narrowlink/package.nix
+++ b/pkgs/by-name/na/narrowlink/package.nix
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       agpl3Only
       mpl20
     ]; # the gateway component is AGPLv3, the rest is MPLv2
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "narrowlink";
   };
 })
diff --git a/pkgs/by-name/nw/nwg-dock/package.nix b/pkgs/by-name/nw/nwg-dock/package.nix
index 8c4d25220941..b42489dcd5d1 100644
--- a/pkgs/by-name/nw/nwg-dock/package.nix
+++ b/pkgs/by-name/nw/nwg-dock/package.nix
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/nwg-piotr/nwg-dock";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "nwg-dock";
   };
 })
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index c2a73185c511..c834df0ca4bd 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -101,8 +101,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/woelper/oculante/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
     mainProgram = "oculante";
-    maintainers = with lib.maintainers; [
-      dit7ya
+    maintainers = [
     ];
   };
 })
diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index 4e71a31ba63f..e15008b15da0 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -318,7 +318,6 @@ goBuild (finalAttrs: {
       if (rocmRequested || cudaRequested || vulkanRequested) then platforms.linux else platforms.unix;
     mainProgram = "ollama";
     maintainers = with maintainers; [
-      dit7ya
       prusnak
     ];
   };
diff --git a/pkgs/by-name/on/onetun/package.nix b/pkgs/by-name/on/onetun/package.nix
index dd5c78f20a4b..a575fd34bed9 100644
--- a/pkgs/by-name/on/onetun/package.nix
+++ b/pkgs/by-name/on/onetun/package.nix
@@ -21,7 +21,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Cross-platform, user-space WireGuard port-forwarder that requires no root-access or system network configurations";
     homepage = "https://github.com/aramperes/onetun";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "onetun";
   };
 })
diff --git a/pkgs/by-name/op/ops/package.nix b/pkgs/by-name/op/ops/package.nix
index 604f6f05958f..4453b2eac891 100644
--- a/pkgs/by-name/op/ops/package.nix
+++ b/pkgs/by-name/op/ops/package.nix
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/nanovms/ops";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "ops";
   };
 })
diff --git a/pkgs/by-name/pa/pairdrop/package.nix b/pkgs/by-name/pa/pairdrop/package.nix
index cbdf6129014c..2a5e0150cfb0 100644
--- a/pkgs/by-name/pa/pairdrop/package.nix
+++ b/pkgs/by-name/pa/pairdrop/package.nix
@@ -54,7 +54,6 @@ buildNpmPackage rec {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       diogotcorreia
-      dit7ya
     ];
   };
 }
diff --git a/pkgs/by-name/ph/photofield/package.nix b/pkgs/by-name/ph/photofield/package.nix
index bb3104055c8f..65d7c7f3c6c8 100644
--- a/pkgs/by-name/ph/photofield/package.nix
+++ b/pkgs/by-name/ph/photofield/package.nix
@@ -82,6 +82,6 @@ buildGoModule {
     homepage = "https://github.com/SmilyOrg/photofield";
     license = lib.licenses.mit;
     mainProgram = "photofield";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/po/pocketbase/package.nix b/pkgs/by-name/po/pocketbase/package.nix
index 81f0d6dd298f..a552db1d6cb6 100644
--- a/pkgs/by-name/po/pocketbase/package.nix
+++ b/pkgs/by-name/po/pocketbase/package.nix
@@ -41,7 +41,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/pocketbase/pocketbase";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       thilobillerbeck
     ];
     mainProgram = "pocketbase";
diff --git a/pkgs/by-name/pq/pql/package.nix b/pkgs/by-name/pq/pql/package.nix
index 697f76fc179b..fc4e032ac81e 100644
--- a/pkgs/by-name/pq/pql/package.nix
+++ b/pkgs/by-name/pq/pql/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Pipelined Query Language";
     homepage = "https://github.com/runreveal/pql";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "pql";
   };
 })
diff --git a/pkgs/by-name/pr/prqlc/package.nix b/pkgs/by-name/pr/prqlc/package.nix
index 2a9ec2d9fbca..cbf5051d8df5 100644
--- a/pkgs/by-name/pr/prqlc/package.nix
+++ b/pkgs/by-name/pr/prqlc/package.nix
@@ -47,6 +47,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/prql/prql";
     changelog = "https://github.com/prql/prql/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/qd/qdrant/package.nix b/pkgs/by-name/qd/qdrant/package.nix
index cf0f155dff40..87b7e0998033 100644
--- a/pkgs/by-name/qd/qdrant/package.nix
+++ b/pkgs/by-name/qd/qdrant/package.nix
@@ -69,7 +69,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/qdrant/qdrant";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       miniharinn
     ];
   };
diff --git a/pkgs/by-name/ra/rathole/package.nix b/pkgs/by-name/ra/rathole/package.nix
index 23355bd7660d..9b4c39372831 100644
--- a/pkgs/by-name/ra/rathole/package.nix
+++ b/pkgs/by-name/ra/rathole/package.nix
@@ -71,7 +71,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.asl20;
     mainProgram = "rathole";
     maintainers = with lib.maintainers; [
-      dit7ya
       xokdvium
     ];
   };
diff --git a/pkgs/by-name/re/replibyte/package.nix b/pkgs/by-name/re/replibyte/package.nix
index 440410e0a585..ac985daae032 100644
--- a/pkgs/by-name/re/replibyte/package.nix
+++ b/pkgs/by-name/re/replibyte/package.nix
@@ -40,6 +40,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "replibyte";
     homepage = "https://github.com/Qovery/replibyte";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/re/requestly/package.nix b/pkgs/by-name/re/requestly/package.nix
index 0f41985cb108..54e2893ed819 100644
--- a/pkgs/by-name/re/requestly/package.nix
+++ b/pkgs/by-name/re/requestly/package.nix
@@ -28,7 +28,7 @@ appimageTools.wrapType2 {
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     homepage = "https://requestly.io";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "requestly";
   };
 }
diff --git a/pkgs/by-name/rm/rmw/package.nix b/pkgs/by-name/rm/rmw/package.nix
index 2d4ed99f794d..157049da2044 100644
--- a/pkgs/by-name/rm/rmw/package.nix
+++ b/pkgs/by-name/rm/rmw/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/theimpossibleastronaut/rmw";
     changelog = "https://github.com/theimpossibleastronaut/rmw/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "rmw";
   };
 })
diff --git a/pkgs/by-name/ro/rofi-rbw/package.nix b/pkgs/by-name/ro/rofi-rbw/package.nix
index ac78998a62ae..8755a93bbfe6 100644
--- a/pkgs/by-name/ro/rofi-rbw/package.nix
+++ b/pkgs/by-name/ro/rofi-rbw/package.nix
@@ -63,7 +63,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       equirosa
-      dit7ya
     ];
     platforms = lib.platforms.linux;
     mainProgram = "rofi-rbw";
diff --git a/pkgs/by-name/rq/rqlite/package.nix b/pkgs/by-name/rq/rqlite/package.nix
index d2c74f507905..41eec3fff74f 100644
--- a/pkgs/by-name/rq/rqlite/package.nix
+++ b/pkgs/by-name/rq/rqlite/package.nix
@@ -39,6 +39,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/rqlite/rqlite";
     changelog = "https://github.com/rqlite/rqlite/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index 0231c0568eed..af91d02edaef 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage rec {
     description = "Personalized AI powered by what you've seen, said, or heard";
     homepage = "https://github.com/louis030195/screen-pipe";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "screen-pipe";
   };
 }
diff --git a/pkgs/by-name/sf/sfz/package.nix b/pkgs/by-name/sf/sfz/package.nix
index c81712879f8d..ebb1c22421c3 100644
--- a/pkgs/by-name/sf/sfz/package.nix
+++ b/pkgs/by-name/sf/sfz/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20 # or
       mit
     ];
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "sfz";
   };
 })
diff --git a/pkgs/by-name/sp/spotify-player/package.nix b/pkgs/by-name/sp/spotify-player/package.nix
index 715bb86c87ce..c1497f3bcee9 100644
--- a/pkgs/by-name/sp/spotify-player/package.nix
+++ b/pkgs/by-name/sp/spotify-player/package.nix
@@ -135,7 +135,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "spotify_player";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      dit7ya
       xyven1
       _71zenith
       caperren
diff --git a/pkgs/by-name/sq/sqld/package.nix b/pkgs/by-name/sq/sqld/package.nix
index 990e4f6236e4..c2c9761e418e 100644
--- a/pkgs/by-name/sq/sqld/package.nix
+++ b/pkgs/by-name/sq/sqld/package.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "LibSQL with extended capabilities like HTTP protocol, replication, and more";
     homepage = "https://github.com/tursodatabase/libsql";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "sqld";
   };
 })
diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index 3ba4e45a181d..6c536a67edc3 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -95,7 +95,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/lovasoa/SQLpage";
     changelog = "https://github.com/lovasoa/SQLpage/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "sqlpage";
   };
 })
diff --git a/pkgs/by-name/st/stable-diffusion-cpp/package.nix b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
index f6bfc5daf6bf..acbc8615f3eb 100644
--- a/pkgs/by-name/st/stable-diffusion-cpp/package.nix
+++ b/pkgs/by-name/st/stable-diffusion-cpp/package.nix
@@ -121,7 +121,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "sd";
     maintainers = with lib.maintainers; [
-      dit7ya
       adriangl
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/sw/swc/package.nix b/pkgs/by-name/sw/swc/package.nix
index e470dbc8d6a3..855b82cf916c 100644
--- a/pkgs/by-name/sw/swc/package.nix
+++ b/pkgs/by-name/sw/swc/package.nix
@@ -25,7 +25,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/swc-project/swc";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       kashw2
     ];
   };
diff --git a/pkgs/by-name/ta/tailspin/package.nix b/pkgs/by-name/ta/tailspin/package.nix
index 40eee21c2f35..70942d64ed6b 100644
--- a/pkgs/by-name/ta/tailspin/package.nix
+++ b/pkgs/by-name/ta/tailspin/package.nix
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/bensadeh/tailspin";
     changelog = "https://github.com/bensadeh/tailspin/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "tspin";
   };
 })
diff --git a/pkgs/by-name/ta/tarantool/package.nix b/pkgs/by-name/ta/tarantool/package.nix
index de084a5d4425..5f78da790f4d 100644
--- a/pkgs/by-name/ta/tarantool/package.nix
+++ b/pkgs/by-name/ta/tarantool/package.nix
@@ -74,6 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.tarantool.io/";
     license = lib.licenses.bsd2;
     mainProgram = "tarantool";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/te/terramate/package.nix b/pkgs/by-name/te/terramate/package.nix
index d81b103a9adb..71875dfa3214 100644
--- a/pkgs/by-name/te/terramate/package.nix
+++ b/pkgs/by-name/te/terramate/package.nix
@@ -41,7 +41,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/terramate-io/terramate/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [
-      dit7ya
       asininemonkey
     ];
   };
diff --git a/pkgs/by-name/to/toast/package.nix b/pkgs/by-name/to/toast/package.nix
index 9a636960ce5b..df787c83a7c2 100644
--- a/pkgs/by-name/to/toast/package.nix
+++ b/pkgs/by-name/to/toast/package.nix
@@ -24,6 +24,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "toast";
     homepage = "https://github.com/stepchowfun/toast";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/tr/tran/package.nix b/pkgs/by-name/tr/tran/package.nix
index ee3fc54f3c2a..85f2a641ba39 100644
--- a/pkgs/by-name/tr/tran/package.nix
+++ b/pkgs/by-name/tr/tran/package.nix
@@ -29,7 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Securely transfer and send anything between computers with TUI";
     homepage = "https://github.com/abdfnx/tran";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "tran";
   };
 })
diff --git a/pkgs/by-name/tr/tridactyl-native/package.nix b/pkgs/by-name/tr/tridactyl-native/package.nix
index 06420474bd6f..1cb496f937d6 100644
--- a/pkgs/by-name/tr/tridactyl-native/package.nix
+++ b/pkgs/by-name/tr/tridactyl-native/package.nix
@@ -30,7 +30,6 @@ buildNimPackage {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       timokau
-      dit7ya
       kiike
     ];
   };
diff --git a/pkgs/by-name/tu/tuc/package.nix b/pkgs/by-name/tu/tuc/package.nix
index 021cf8c57333..fa29b4d809f5 100644
--- a/pkgs/by-name/tu/tuc/package.nix
+++ b/pkgs/by-name/tu/tuc/package.nix
@@ -21,6 +21,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "tuc";
     homepage = "https://github.com/riquito/tuc";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/tu/tunwg/package.nix b/pkgs/by-name/tu/tunwg/package.nix
index 0578714e492b..1b274a9e3373 100644
--- a/pkgs/by-name/tu/tunwg/package.nix
+++ b/pkgs/by-name/tu/tunwg/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Secure private tunnel to your local servers";
     homepage = "https://github.com/ntnj/tunwg";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "tunwg";
   };
 })
diff --git a/pkgs/by-name/vi/virter/package.nix b/pkgs/by-name/vi/virter/package.nix
index a6abd7a701f4..09fec2fee961 100644
--- a/pkgs/by-name/vi/virter/package.nix
+++ b/pkgs/by-name/vi/virter/package.nix
@@ -54,7 +54,7 @@ buildGoModule (finalAttrs: {
     description = "Command line tool for simple creation and cloning of virtual machines based on libvirt";
     homepage = "https://github.com/LINBIT/virter";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "virter";
   };
 })
diff --git a/pkgs/by-name/vt/vt-cli/package.nix b/pkgs/by-name/vt/vt-cli/package.nix
index 95c886b16639..aba81d280e9c 100644
--- a/pkgs/by-name/vt/vt-cli/package.nix
+++ b/pkgs/by-name/vt/vt-cli/package.nix
@@ -27,6 +27,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/VirusTotal/vt-cli/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "vt";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/wa/wasmedge/package.nix b/pkgs/by-name/wa/wasmedge/package.nix
index ef53ac37b52f..335903289181 100644
--- a/pkgs/by-name/wa/wasmedge/package.nix
+++ b/pkgs/by-name/wa/wasmedge/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wasmedge.org/";
     license = with lib.licenses; [ asl20 ];
     description = "Lightweight, high-performance, and extensible WebAssembly runtime for cloud native, edge, and decentralized applications";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/wa/wasmi/package.nix b/pkgs/by-name/wa/wasmi/package.nix
index 1765e28f011b..c112bc5a59ff 100644
--- a/pkgs/by-name/wa/wasmi/package.nix
+++ b/pkgs/by-name/wa/wasmi/package.nix
@@ -29,6 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
     ];
     mainProgram = "wasmi_cli";
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/wa/waylevel/package.nix b/pkgs/by-name/wa/waylevel/package.nix
index 9f936786a092..d0e7d00ec6dc 100644
--- a/pkgs/by-name/wa/waylevel/package.nix
+++ b/pkgs/by-name/wa/waylevel/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Tool to print wayland toplevels and other compositor info";
     homepage = "https://git.sr.ht/~shinyzenith/waylevel";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "waylevel";
   };
diff --git a/pkgs/by-name/wa/waylogout/package.nix b/pkgs/by-name/wa/waylogout/package.nix
index 51eeed5f06f2..718703629fd8 100644
--- a/pkgs/by-name/wa/waylogout/package.nix
+++ b/pkgs/by-name/wa/waylogout/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
     description = "Graphical logout/suspend/reboot/shutdown dialog for wayland";
     homepage = "https://github.com/loserMcloser/waylogout";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "waylogout";
   };
diff --git a/pkgs/by-name/wa/wayshot/package.nix b/pkgs/by-name/wa/wayshot/package.nix
index bdb701fd0a9c..b3b30cb4d33e 100644
--- a/pkgs/by-name/wa/wayshot/package.nix
+++ b/pkgs/by-name/wa/wayshot/package.nix
@@ -37,7 +37,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/waycrate/wayshot";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
-      dit7ya
       id3v1669
       Subserial
     ];
diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index a8b4d1c0ed7a..06c118287c79 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -33,6 +33,6 @@ buildGoModule (finalAttrs: {
     description = "ML-first vector search engine";
     homepage = "https://github.com/weaviate/weaviate";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/wh/whisper-cpp/package.nix b/pkgs/by-name/wh/whisper-cpp/package.nix
index 5cbbb917a407..7d031fe3a93d 100644
--- a/pkgs/by-name/wh/whisper-cpp/package.nix
+++ b/pkgs/by-name/wh/whisper-cpp/package.nix
@@ -202,7 +202,6 @@ effectiveStdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     badPlatforms = optionals cudaSupport lib.platforms.darwin;
     maintainers = with lib.maintainers; [
-      dit7ya
       hughobrien
       aviallon
     ];
diff --git a/pkgs/by-name/wi/windmill/package.nix b/pkgs/by-name/wi/windmill/package.nix
index 2db1ab463f8f..1b23cef58f6a 100644
--- a/pkgs/by-name/wi/windmill/package.nix
+++ b/pkgs/by-name/wi/windmill/package.nix
@@ -252,7 +252,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://windmill.dev";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      dit7ya
       happysalada
     ];
     mainProgram = "windmill";
diff --git a/pkgs/by-name/xp/xplorer/package.nix b/pkgs/by-name/xp/xplorer/package.nix
index d30c6109eecf..d61102e6fe8d 100644
--- a/pkgs/by-name/xp/xplorer/package.nix
+++ b/pkgs/by-name/xp/xplorer/package.nix
@@ -92,7 +92,7 @@ rustPlatform.buildRustPackage {
     description = "Customizable, modern file manager";
     homepage = "https://xplorer.space";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
     mainProgram = "xplorer";
   };
 }
diff --git a/pkgs/by-name/ze/zed/package.nix b/pkgs/by-name/ze/zed/package.nix
index 04456bd1b434..0aa12c6d857e 100644
--- a/pkgs/by-name/ze/zed/package.nix
+++ b/pkgs/by-name/ze/zed/package.nix
@@ -46,7 +46,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/brimdata/zed/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      dit7ya
       knl
     ];
   };
diff --git a/pkgs/by-name/zf/zf/package.nix b/pkgs/by-name/zf/zf/package.nix
index 1090bc7267c1..2b235464a26b 100644
--- a/pkgs/by-name/zf/zf/package.nix
+++ b/pkgs/by-name/zf/zf/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
-      dit7ya
       mmlb
     ];
     mainProgram = "zf";
diff --git a/pkgs/by-name/zi/zincsearch/package.nix b/pkgs/by-name/zi/zincsearch/package.nix
index 2faae9dced94..53da2bc8ed61 100644
--- a/pkgs/by-name/zi/zincsearch/package.nix
+++ b/pkgs/by-name/zi/zincsearch/package.nix
@@ -55,6 +55,6 @@ buildGoModule rec {
     mainProgram = "zincsearch";
     homepage = "https://zincsearch-docs.zinc.dev/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/zi/zine/package.nix b/pkgs/by-name/zi/zine/package.nix
index 9a9e3349f052..07fb9133440b 100644
--- a/pkgs/by-name/zi/zine/package.nix
+++ b/pkgs/by-name/zi/zine/package.nix
@@ -35,8 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/zineland/zine";
     changelog = "https://github.com/zineland/zine/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      dit7ya
+    maintainers = [
     ];
     mainProgram = "zine";
   };
diff --git a/pkgs/development/python-modules/easyocr/default.nix b/pkgs/development/python-modules/easyocr/default.nix
index 604213314d25..00e7956ae8fb 100644
--- a/pkgs/development/python-modules/easyocr/default.nix
+++ b/pkgs/development/python-modules/easyocr/default.nix
@@ -79,6 +79,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/JaidedAI/EasyOCR";
     changelog = "https://github.com/JaidedAI/EasyOCR/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sentence-transformers/default.nix b/pkgs/development/python-modules/sentence-transformers/default.nix
index 743adf0efdcb..e9e46a0ca2d2 100644
--- a/pkgs/development/python-modules/sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/sentence-transformers/default.nix
@@ -181,6 +181,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/huggingface/sentence-transformers";
     changelog = "https://github.com/huggingface/sentence-transformers/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dit7ya ];
+    maintainers = [ ];
   };
 })
