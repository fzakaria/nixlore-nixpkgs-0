From: "Alvar Penning" <post@0x21.biz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove oxzi
Date: Mon, 23 Mar 2026 20:22:00 +0000
Message-ID: <502799.patch.6d7364a370e4@nixpkgs.nixlore.dev>
In-Reply-To: <502799@nixpkgs.nixlore.dev>
References: <502799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502799/commits/6d7364a370e48723d95a3c560d887629a275736b
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                            | 7 -------
 .../monitoring/prometheus/alertmanager-irc-relay.nix       | 2 +-
 nixos/modules/services/networking/ucarp.nix                | 2 +-
 nixos/tests/ucarp.nix                                      | 2 +-
 pkgs/applications/networking/firehol/default.nix           | 2 +-
 pkgs/applications/networking/firehol/iprange.nix           | 2 +-
 .../networking/irc/weechat/scripts/multiline/default.nix   | 2 +-
 .../networking/irc/weechat/scripts/weechat-otr/default.nix | 2 +-
 pkgs/by-name/bo/bonnmotion/package.nix                     | 2 +-
 pkgs/by-name/bt/btlejack/package.nix                       | 2 +-
 pkgs/by-name/cb/cbeams/package.nix                         | 1 -
 pkgs/by-name/cl/claws-mail/package.nix                     | 1 -
 pkgs/by-name/et/et/package.nix                             | 2 +-
 pkgs/by-name/go/go-shadowsocks2/package.nix                | 2 +-
 pkgs/by-name/gt/gtimelog/package.nix                       | 2 +-
 pkgs/by-name/ha/hash_extender/package.nix                  | 2 +-
 pkgs/by-name/je/jellycli/package.nix                       | 2 +-
 pkgs/by-name/li/libbtbb/package.nix                        | 2 +-
 pkgs/by-name/li/libetpan/package.nix                       | 2 +-
 pkgs/by-name/ol/olm/package.nix                            | 1 -
 pkgs/by-name/op/openrct2/package.nix                       | 1 -
 pkgs/by-name/sh/shellharden/package.nix                    | 2 +-
 pkgs/by-name/sl/slstatus/package.nix                       | 1 -
 pkgs/by-name/sm/smu/package.nix                            | 2 +-
 pkgs/by-name/sp/spdx-license-list-data/package.nix         | 4 +---
 pkgs/by-name/ss/ssh-key-confirmer/package.nix              | 2 +-
 pkgs/by-name/ti/tinycbor/package.nix                       | 2 +-
 pkgs/by-name/ub/ubertooth/package.nix                      | 2 +-
 pkgs/by-name/uc/ucarp/package.nix                          | 2 +-
 pkgs/by-name/um/umlet/package.nix                          | 2 +-
 pkgs/by-name/wa/watson/package.nix                         | 1 -
 pkgs/development/python-modules/ajsonrpc/default.nix       | 2 +-
 pkgs/development/python-modules/bleak/default.nix          | 2 +-
 pkgs/development/python-modules/cbor/default.nix           | 2 +-
 pkgs/development/python-modules/flask-httpauth/default.nix | 2 +-
 pkgs/development/python-modules/fpdf/default.nix           | 2 +-
 pkgs/development/python-modules/geojson/default.nix        | 2 +-
 pkgs/development/python-modules/json-rpc/default.nix       | 2 +-
 pkgs/development/python-modules/pynmea2/default.nix        | 2 +-
 pkgs/development/python-modules/pytmx/default.nix          | 2 +-
 pkgs/development/python-modules/txdbus/default.nix         | 2 +-
 41 files changed, 34 insertions(+), 49 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48b14d633b6f..d1497e2a821d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -20475,13 +20475,6 @@
     name = "Jan Malakhovski";
     keys = [ { fingerprint = "514B B966 B46E 3565 0508  86E8 0E6C A66E 5C55 7AA8"; } ];
   };
-  oxzi = {
-    email = "post@0x21.biz";
-    github = "oxzi";
-    githubId = 8402811;
-    name = "Alvar Penning";
-    keys = [ { fingerprint = "EB14 4E67 E57D 27E2 B5A4  CD8C F32A 4563 7FA2 5E31"; } ];
-  };
   oynqr = {
     email = "pd-nixpkgs@3b.pm";
     github = "oynqr";
diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
index a5659c3bfbd9..02a354ab8735 100644
--- a/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
+++ b/nixos/modules/services/monitoring/prometheus/alertmanager-irc-relay.nix
@@ -104,5 +104,5 @@ in
     };
   };
 
-  meta.maintainers = [ lib.maintainers.oxzi ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
index 35708a246273..a3375b2a64e6 100644
--- a/nixos/modules/services/networking/ucarp.nix
+++ b/nixos/modules/services/networking/ucarp.nix
@@ -180,5 +180,5 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ oxzi ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/tests/ucarp.nix b/nixos/tests/ucarp.nix
index 385412d60120..75a90f2e6a05 100644
--- a/nixos/tests/ucarp.nix
+++ b/nixos/tests/ucarp.nix
@@ -41,7 +41,7 @@ let
 in
 {
   name = "ucarp";
-  meta.maintainers = with lib.maintainers; [ oxzi ];
+  meta.maintainers = [ ];
 
   nodes = {
     hostA = mkUcarpHost addrHostA;
diff --git a/pkgs/applications/networking/firehol/default.nix b/pkgs/applications/networking/firehol/default.nix
index 37f32da7e7c5..d70929cada41 100644
--- a/pkgs/applications/networking/firehol/default.nix
+++ b/pkgs/applications/networking/firehol/default.nix
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://firehol.org/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/networking/firehol/iprange.nix b/pkgs/applications/networking/firehol/iprange.nix
index e2cf0263e69e..02ccc9bfb4d4 100644
--- a/pkgs/applications/networking/firehol/iprange.nix
+++ b/pkgs/applications/networking/firehol/iprange.nix
@@ -18,6 +18,6 @@ stdenv.mkDerivation rec {
     mainProgram = "iprange";
     homepage = "https://github.com/firehol/iprange";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
index 14e16ab8d5d3..86814435fbfa 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/multiline/default.nix
@@ -40,6 +40,6 @@ stdenv.mkDerivation {
   meta = {
     description = "Multi-line edit box";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
index ff2e13479888..cfba7ec0d2d8 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-otr/default.nix
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://github.com/mmb/weechat-otr";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     description = "WeeChat script for Off-the-Record messaging";
     knownVulnerabilities = [
       "There is no upstream release since 2018-03."
diff --git a/pkgs/by-name/bo/bonnmotion/package.nix b/pkgs/by-name/bo/bonnmotion/package.nix
index 2cfbbddfa2c3..3e2cb250f4a1 100644
--- a/pkgs/by-name/bo/bonnmotion/package.nix
+++ b/pkgs/by-name/bo/bonnmotion/package.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
       binaryBytecode # source bundles dependency jars
     ];
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/bt/btlejack/package.nix b/pkgs/by-name/bt/btlejack/package.nix
index 80d6d7c400b5..41815eda69de 100644
--- a/pkgs/by-name/bt/btlejack/package.nix
+++ b/pkgs/by-name/bt/btlejack/package.nix
@@ -34,6 +34,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Bluetooth Low Energy Swiss-army knife";
     mainProgram = "btlejack";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/cb/cbeams/package.nix b/pkgs/by-name/cb/cbeams/package.nix
index 0c779faef23f..92a1dfe7dc23 100644
--- a/pkgs/by-name/cb/cbeams/package.nix
+++ b/pkgs/by-name/cb/cbeams/package.nix
@@ -37,7 +37,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Command-line program to draw animated colored circles in the terminal";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      oxzi
       sigmanificient
     ];
   };
diff --git a/pkgs/by-name/cl/claws-mail/package.nix b/pkgs/by-name/cl/claws-mail/package.nix
index 63b146f3a33b..ec458e47c380 100644
--- a/pkgs/by-name/cl/claws-mail/package.nix
+++ b/pkgs/by-name/cl/claws-mail/package.nix
@@ -351,7 +351,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       fpletz
-      oxzi
       ajs124
     ];
   };
diff --git a/pkgs/by-name/et/et/package.nix b/pkgs/by-name/et/et/package.nix
index c4267c32d924..e4478f3e3d68 100644
--- a/pkgs/by-name/et/et/package.nix
+++ b/pkgs/by-name/et/et/package.nix
@@ -35,6 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/oxzi/et";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/go/go-shadowsocks2/package.nix b/pkgs/by-name/go/go-shadowsocks2/package.nix
index 04f36bd05188..66e644af9835 100644
--- a/pkgs/by-name/go/go-shadowsocks2/package.nix
+++ b/pkgs/by-name/go/go-shadowsocks2/package.nix
@@ -21,7 +21,7 @@ buildGoModule (finalAttrs: {
     description = "Fresh implementation of Shadowsocks in Go";
     homepage = "https://github.com/shadowsocks/go-shadowsocks2/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     mainProgram = "go-shadowsocks2";
   };
 })
diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
index c04be6f6f1b6..4cf7dbeb41c8 100644
--- a/pkgs/by-name/gt/gtimelog/package.nix
+++ b/pkgs/by-name/gt/gtimelog/package.nix
@@ -76,6 +76,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     '';
     homepage = "https://gtimelog.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ha/hash_extender/package.nix b/pkgs/by-name/ha/hash_extender/package.nix
index 896094f26626..4dc84bb5ba5c 100644
--- a/pkgs/by-name/ha/hash_extender/package.nix
+++ b/pkgs/by-name/ha/hash_extender/package.nix
@@ -58,6 +58,6 @@ stdenv.mkDerivation {
     mainProgram = "hash_extender";
     homepage = "https://github.com/iagox86/hash_extender";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/je/jellycli/package.nix b/pkgs/by-name/je/jellycli/package.nix
index 23c8a485d328..60c597431132 100644
--- a/pkgs/by-name/je/jellycli/package.nix
+++ b/pkgs/by-name/je/jellycli/package.nix
@@ -35,7 +35,7 @@ buildGoModule (finalAttrs: {
     '';
     homepage = "https://github.com/tryffel/jellycli";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     mainProgram = "jellycli";
   };
 })
diff --git a/pkgs/by-name/li/libbtbb/package.nix b/pkgs/by-name/li/libbtbb/package.nix
index c2bb0427e626..a95268f32bab 100644
--- a/pkgs/by-name/li/libbtbb/package.nix
+++ b/pkgs/by-name/li/libbtbb/package.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Bluetooth baseband decoding library";
     homepage = "https://github.com/greatscottgadgets/libbtbb";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/li/libetpan/package.nix b/pkgs/by-name/li/libetpan/package.nix
index 4ce6ea58d849..c9f3a1566389 100644
--- a/pkgs/by-name/li/libetpan/package.nix
+++ b/pkgs/by-name/li/libetpan/package.nix
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Mail Framework for the C Language";
     homepage = "https://www.etpan.org/libetpan.html";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/ol/olm/package.nix b/pkgs/by-name/ol/olm/package.nix
index 70434dcb6b6e..37ed67e9fb2f 100644
--- a/pkgs/by-name/ol/olm/package.nix
+++ b/pkgs/by-name/ol/olm/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       tilpner
-      oxzi
     ];
     knownVulnerabilities = [
       ''
diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 2617d10b9b95..485fe8258b63 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -147,7 +147,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      oxzi
       keenanweaver
       kylerisse
     ];
diff --git a/pkgs/by-name/sh/shellharden/package.nix b/pkgs/by-name/sh/shellharden/package.nix
index 11e483d7c73d..ed8b2893195a 100644
--- a/pkgs/by-name/sh/shellharden/package.nix
+++ b/pkgs/by-name/sh/shellharden/package.nix
@@ -28,6 +28,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://github.com/anordal/shellharden";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sl/slstatus/package.nix b/pkgs/by-name/sl/slstatus/package.nix
index 1bf9c9330cf1..fb6ad9230a17 100644
--- a/pkgs/by-name/sl/slstatus/package.nix
+++ b/pkgs/by-name/sl/slstatus/package.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Status monitor for window managers that use WM_NAME like dwm";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      oxzi
       qusic
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/sm/smu/package.nix b/pkgs/by-name/sm/smu/package.nix
index e41ef3a50d3c..926d367241b0 100644
--- a/pkgs/by-name/sm/smu/package.nix
+++ b/pkgs/by-name/sm/smu/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "smu";
     homepage = "https://github.com/Gottox/smu";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/sp/spdx-license-list-data/package.nix b/pkgs/by-name/sp/spdx-license-list-data/package.nix
index 10b0dc7bb5ed..44a713ba1c62 100644
--- a/pkgs/by-name/sp/spdx-license-list-data/package.nix
+++ b/pkgs/by-name/sp/spdx-license-list-data/package.nix
@@ -54,9 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Various data formats for the SPDX License List";
     homepage = "https://github.com/spdx/license-list-data";
     license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [
-      oxzi
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ss/ssh-key-confirmer/package.nix b/pkgs/by-name/ss/ssh-key-confirmer/package.nix
index cbe74a8eaf64..af83bb2e5c24 100644
--- a/pkgs/by-name/ss/ssh-key-confirmer/package.nix
+++ b/pkgs/by-name/ss/ssh-key-confirmer/package.nix
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     description = "Test ssh login key acceptance without having the private key";
     homepage = "https://github.com/benjojo/ssh-key-confirmer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     mainProgram = "ssh-key-confirmer";
   };
 })
diff --git a/pkgs/by-name/ti/tinycbor/package.nix b/pkgs/by-name/ti/tinycbor/package.nix
index 475dbf5ed752..2d26f74e72bc 100644
--- a/pkgs/by-name/ti/tinycbor/package.nix
+++ b/pkgs/by-name/ti/tinycbor/package.nix
@@ -22,6 +22,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cbordump";
     homepage = "https://github.com/intel/tinycbor";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ub/ubertooth/package.nix b/pkgs/by-name/ub/ubertooth/package.nix
index de9bac3f0be8..7e631186081c 100644
--- a/pkgs/by-name/ub/ubertooth/package.nix
+++ b/pkgs/by-name/ub/ubertooth/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source wireless development platform suitable for Bluetooth experimentation";
     homepage = "https://github.com/greatscottgadgets/ubertooth";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/uc/ucarp/package.nix b/pkgs/by-name/uc/ucarp/package.nix
index c73f0f85258d..f683584288ec 100644
--- a/pkgs/by-name/uc/ucarp/package.nix
+++ b/pkgs/by-name/uc/ucarp/package.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
       bsd2
       gpl2Plus
     ];
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     mainProgram = "ucarp";
   };
 })
diff --git a/pkgs/by-name/um/umlet/package.nix b/pkgs/by-name/um/umlet/package.nix
index 3a8ccc4097da..413242b89524 100644
--- a/pkgs/by-name/um/umlet/package.nix
+++ b/pkgs/by-name/um/umlet/package.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     homepage = "https://www.umlet.com";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "umlet";
   };
diff --git a/pkgs/by-name/wa/watson/package.nix b/pkgs/by-name/wa/watson/package.nix
index ac40aa788a79..a587e2024581 100644
--- a/pkgs/by-name/wa/watson/package.nix
+++ b/pkgs/by-name/wa/watson/package.nix
@@ -61,7 +61,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     maintainers = with lib.maintainers; [
       mguentner
       nathyong
-      oxzi
     ];
   };
 })
diff --git a/pkgs/development/python-modules/ajsonrpc/default.nix b/pkgs/development/python-modules/ajsonrpc/default.nix
index 23125e5095fc..a73828912981 100644
--- a/pkgs/development/python-modules/ajsonrpc/default.nix
+++ b/pkgs/development/python-modules/ajsonrpc/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/pavlov99/ajsonrpc";
     changelog = "https://github.com/pavlov99/ajsonrpc/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     mainProgram = "async-json-rpc-server";
   };
 }
diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
index 13e38b84069f..9da47d95301b 100644
--- a/pkgs/development/python-modules/bleak/default.nix
+++ b/pkgs/development/python-modules/bleak/default.nix
@@ -77,6 +77,6 @@ buildPythonPackage rec {
     changelog = "https://github.com/hbldh/bleak/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/cbor/default.nix b/pkgs/development/python-modules/cbor/default.nix
index 6dcdcf288a58..ffe0e86d7a87 100644
--- a/pkgs/development/python-modules/cbor/default.nix
+++ b/pkgs/development/python-modules/cbor/default.nix
@@ -22,6 +22,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/brianolson/cbor_py";
     description = "Concise Binary Object Representation (CBOR) library";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/flask-httpauth/default.nix b/pkgs/development/python-modules/flask-httpauth/default.nix
index 34936555836d..1ad63dd603da 100644
--- a/pkgs/development/python-modules/flask-httpauth/default.nix
+++ b/pkgs/development/python-modules/flask-httpauth/default.nix
@@ -31,6 +31,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/miguelgrinberg/Flask-HTTPAuth";
     changelog = "https://github.com/miguelgrinberg/Flask-HTTPAuth/blob/v${version}/CHANGES.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fpdf/default.nix b/pkgs/development/python-modules/fpdf/default.nix
index 4ceac163a46e..4b71d8d36f39 100644
--- a/pkgs/development/python-modules/fpdf/default.nix
+++ b/pkgs/development/python-modules/fpdf/default.nix
@@ -21,6 +21,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/reingart/pyfpdf";
     description = "Simple PDF generation for Python";
     license = lib.licenses.lgpl3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/geojson/default.nix b/pkgs/development/python-modules/geojson/default.nix
index 2c04045558c5..f5883c7efff4 100644
--- a/pkgs/development/python-modules/geojson/default.nix
+++ b/pkgs/development/python-modules/geojson/default.nix
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     changelog = "https://github.com/jazzband/geojson/blob/${finalAttrs.src.tag}/CHANGELOG.rst";
     description = "Python bindings and utilities for GeoJSON";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
     teams = [ lib.teams.geospatial ];
   };
 })
diff --git a/pkgs/development/python-modules/json-rpc/default.nix b/pkgs/development/python-modules/json-rpc/default.nix
index 1b960d9ff83c..10e4ae35245f 100644
--- a/pkgs/development/python-modules/json-rpc/default.nix
+++ b/pkgs/development/python-modules/json-rpc/default.nix
@@ -28,6 +28,6 @@ buildPythonPackage rec {
     description = "JSON-RPC 1/2 transport implementation";
     homepage = "https://github.com/pavlov99/json-rpc";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pynmea2/default.nix b/pkgs/development/python-modules/pynmea2/default.nix
index b12f2b38cbca..f4ed6545bd8f 100644
--- a/pkgs/development/python-modules/pynmea2/default.nix
+++ b/pkgs/development/python-modules/pynmea2/default.nix
@@ -37,6 +37,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/Knio/pynmea2";
     changelog = "https://github.com/Knio/pynmea2/releases/tag/${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
index d29dffa189a6..83cd7fd1b3c7 100644
--- a/pkgs/development/python-modules/pytmx/default.nix
+++ b/pkgs/development/python-modules/pytmx/default.nix
@@ -52,6 +52,6 @@ buildPythonPackage {
     homepage = "https://github.com/bitcraft/PyTMX";
     description = "Python library to read Tiled Map Editor's TMX maps";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/txdbus/default.nix b/pkgs/development/python-modules/txdbus/default.nix
index 83f1809a0ec3..5e3dd2fc3d4d 100644
--- a/pkgs/development/python-modules/txdbus/default.nix
+++ b/pkgs/development/python-modules/txdbus/default.nix
@@ -27,6 +27,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/cocagne/txdbus";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ oxzi ];
+    maintainers = [ ];
   };
 }
