From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: remove mvs
Date: Wed, 23 Sep 2026 17:14:10 +0000
Message-ID: <566270.patch.aeb1a4906f70@nixpkgs.nixlore.dev>
In-Reply-To: <566270@nixpkgs.nixlore.dev>
References: <566270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566270/commits/aeb1a4906f70d8512a222535a540275b360bf113
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs-committers/pull/125#issuecomment-5775600198
---
 maintainers/maintainer-list.nix             | 6 ------
 nixos/modules/config/sysfs.nix              | 2 +-
 nixos/modules/hardware/iosched.nix          | 2 +-
 nixos/modules/services/web-apps/akkoma.nix  | 2 +-
 nixos/tests/sysfs.nix                       | 2 +-
 pkgs/by-name/ak/akkoma-admin-fe/package.nix | 2 +-
 pkgs/by-name/ak/akkoma-fe/package.nix       | 2 +-
 pkgs/by-name/ak/akkoma/package.nix          | 2 +-
 pkgs/by-name/al/alsa-ucm-conf/package.nix   | 1 -
 pkgs/by-name/al/alsa-utils-nhlt/package.nix | 2 +-
 pkgs/by-name/ba/bakelite/package.nix        | 2 +-
 pkgs/by-name/bl/blobs_gg/package.nix        | 2 +-
 pkgs/by-name/cl/cloak/package.nix           | 2 +-
 pkgs/by-name/fl/flex-ncat/package.nix       | 2 +-
 pkgs/by-name/fl/flex-ndax/package.nix       | 2 +-
 pkgs/by-name/fr/freedv/package.nix          | 5 +----
 pkgs/by-name/hd/hdr10plus/package.nix       | 2 +-
 pkgs/by-name/in/integrity-scrub/package.nix | 2 +-
 pkgs/by-name/ka/kappanhang/package.nix      | 2 +-
 pkgs/by-name/li/linux-manual/package.nix    | 2 +-
 pkgs/by-name/lp/lpcnet/package.nix          | 5 +----
 pkgs/by-name/pr/prctl/package.nix           | 2 +-
 pkgs/by-name/sy/sydbox/package.nix          | 5 +----
 pkgs/by-name/xn/xnec2c/package.nix          | 2 +-
 24 files changed, 22 insertions(+), 38 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8702379d3f11..45802bf2c9ef 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19998,12 +19998,6 @@
     githubId = 6455574;
     name = "Matt Votava";
   };
-  mvs = {
-    email = "mvs@nya.yt";
-    github = "illdefined";
-    githubId = 772914;
-    name = "Mikael Voss";
-  };
   mwdomino = {
     email = "matt@dominey.io";
     github = "mwdomino";
diff --git a/nixos/modules/config/sysfs.nix b/nixos/modules/config/sysfs.nix
index a8cb283c5d0c..2f23d171c7c6 100644
--- a/nixos/modules/config/sysfs.nix
+++ b/nixos/modules/config/sysfs.nix
@@ -261,5 +261,5 @@ in
     }) cfg;
   };
 
-  meta.maintainers = with lib.maintainers; [ mvs ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/hardware/iosched.nix b/nixos/modules/hardware/iosched.nix
index bd2511131eb3..1fbe300e8cc7 100644
--- a/nixos/modules/hardware/iosched.nix
+++ b/nixos/modules/hardware/iosched.nix
@@ -185,5 +185,5 @@ in
         ];
       };
 
-  meta.maintainers = with lib.maintainers; [ mvs ];
+  meta.maintainers = [ ];
 }
diff --git a/nixos/modules/services/web-apps/akkoma.nix b/nixos/modules/services/web-apps/akkoma.nix
index c351c87e72a8..cec8b819ac96 100644
--- a/nixos/modules/services/web-apps/akkoma.nix
+++ b/nixos/modules/services/web-apps/akkoma.nix
@@ -1393,6 +1393,6 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ mvs ];
+  meta.maintainers = [ ];
   meta.doc = ./akkoma.md;
 }
diff --git a/nixos/tests/sysfs.nix b/nixos/tests/sysfs.nix
index c8d0bdb884f8..98ea3d5c05eb 100644
--- a/nixos/tests/sysfs.nix
+++ b/nixos/tests/sysfs.nix
@@ -2,7 +2,7 @@
 
 {
   name = "sysfs";
-  meta.maintainers = with lib.maintainers; [ mvs ];
+  meta.maintainers = [ ];
 
   nodes.machine = {
     boot.kernel.sysfs = {
diff --git a/pkgs/by-name/ak/akkoma-admin-fe/package.nix b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
index 33660009e70b..4d4d93e70bdb 100644
--- a/pkgs/by-name/ak/akkoma-admin-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-admin-fe/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Admin interface for Akkoma";
     homepage = "https://akkoma.dev/AkkomaGang/akkoma-fe/";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ak/akkoma-fe/package.nix b/pkgs/by-name/ak/akkoma-fe/package.nix
index 7f3060c9c6d3..abda42fe4d23 100644
--- a/pkgs/by-name/ak/akkoma-fe/package.nix
+++ b/pkgs/by-name/ak/akkoma-fe/package.nix
@@ -70,6 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Frontend for Akkoma";
     homepage = "https://akkoma.dev/AkkomaGang/akkoma-fe/";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ak/akkoma/package.nix b/pkgs/by-name/ak/akkoma/package.nix
index 62ec12ec6580..c9f677eb0d23 100644
--- a/pkgs/by-name/ak/akkoma/package.nix
+++ b/pkgs/by-name/ak/akkoma/package.nix
@@ -92,7 +92,7 @@ beamPackages.mixRelease (finalAttrs: {
     homepage = "https://akkoma.social";
     changelog = "https://akkoma.dev/AkkomaGang/akkoma/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/al/alsa-ucm-conf/package.nix b/pkgs/by-name/al/alsa-ucm-conf/package.nix
index 261b09ad78a6..0b6297a72415 100644
--- a/pkgs/by-name/al/alsa-ucm-conf/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf/package.nix
@@ -58,7 +58,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       roastiek
-      mvs
       nick-linux
     ];
 
diff --git a/pkgs/by-name/al/alsa-utils-nhlt/package.nix b/pkgs/by-name/al/alsa-utils-nhlt/package.nix
index 70fb3b554ee4..c03ce3137f8e 100644
--- a/pkgs/by-name/al/alsa-utils-nhlt/package.nix
+++ b/pkgs/by-name/al/alsa-utils-nhlt/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool to extract microphone array information from ACPI NHLT table";
     homepage = "http://www.alsa-project.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     mainProgram = "nhlt-dmic-info";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ba/bakelite/package.nix b/pkgs/by-name/ba/bakelite/package.nix
index 2505599b78e1..299c4b8e4a4b 100644
--- a/pkgs/by-name/ba/bakelite/package.nix
+++ b/pkgs/by-name/ba/bakelite/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     description = "Incremental backup with strong cryptographic confidentality";
     mainProgram = "bakelite";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     # no support for Darwin (yet: https://github.com/richfelker/bakelite/pull/5)
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/bl/blobs_gg/package.nix b/pkgs/by-name/bl/blobs_gg/package.nix
index 07dbc06250cb..0170e1e6d16c 100644
--- a/pkgs/by-name/bl/blobs_gg/package.nix
+++ b/pkgs/by-name/bl/blobs_gg/package.nix
@@ -34,6 +34,6 @@ stdenvNoCC.mkDerivation {
     description = "Blob emoji from blobs.gg repacked as APNG";
     homepage = "https://blobs.gg";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cl/cloak/package.nix b/pkgs/by-name/cl/cloak/package.nix
index 91609fbab10b..f095c4fac89e 100644
--- a/pkgs/by-name/cl/cloak/package.nix
+++ b/pkgs/by-name/cl/cloak/package.nix
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/evansmurithi/cloak";
     description = "Command-line OTP authenticator application";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     mainProgram = "cloak";
   };
 })
diff --git a/pkgs/by-name/fl/flex-ncat/package.nix b/pkgs/by-name/fl/flex-ncat/package.nix
index b6f7de484d9f..743728b7c1b9 100644
--- a/pkgs/by-name/fl/flex-ncat/package.nix
+++ b/pkgs/by-name/fl/flex-ncat/package.nix
@@ -25,7 +25,7 @@ buildGoModule (finalAttrs: {
     description = "FlexRadio remote control (CAT) via hamlib/rigctl protocol";
     changelog = "https://github.com/kc2g-flex-tools/nCAT/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     mainProgram = "nCAT";
   };
 })
diff --git a/pkgs/by-name/fl/flex-ndax/package.nix b/pkgs/by-name/fl/flex-ndax/package.nix
index 817f8a1aad65..5306ac8719f1 100644
--- a/pkgs/by-name/fl/flex-ndax/package.nix
+++ b/pkgs/by-name/fl/flex-ndax/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     description = "FlexRadio digital audio transport (DAX) connector for PulseAudio";
     changelog = "https://github.com/kc2g-flex-tools/nDAX/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     mainProgram = "nDAX";
   };
 })
diff --git a/pkgs/by-name/fr/freedv/package.nix b/pkgs/by-name/fr/freedv/package.nix
index 4a1aa61c73c9..df3c685e9c2b 100644
--- a/pkgs/by-name/fr/freedv/package.nix
+++ b/pkgs/by-name/fr/freedv/package.nix
@@ -200,10 +200,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://freedv.org/";
     description = "Digital voice for HF radio";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [
-      mvs
-      wegank
-    ];
+    maintainers = with lib.maintainers; [ wegank ];
     platforms = lib.platforms.unix;
     mainProgram = "freedv";
   };
diff --git a/pkgs/by-name/hd/hdr10plus/package.nix b/pkgs/by-name/hd/hdr10plus/package.nix
index d4e605998cc9..0d3cad85acbe 100644
--- a/pkgs/by-name/hd/hdr10plus/package.nix
+++ b/pkgs/by-name/hd/hdr10plus/package.nix
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/quietvoid/hdr10plus_tool";
     changelog = "https://github.com/quietvoid/hdr10plus_tool/releases/tag/${hdr10plus_tool.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     pkgConfigModules = [ "hdr10plus-rs" ];
   };
 })
diff --git a/pkgs/by-name/in/integrity-scrub/package.nix b/pkgs/by-name/in/integrity-scrub/package.nix
index 55044442f46d..86c798983538 100644
--- a/pkgs/by-name/in/integrity-scrub/package.nix
+++ b/pkgs/by-name/in/integrity-scrub/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/illdefined/integrity-scrub";
     description = "Scrub dm-integrity devices";
     license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "integrity-scrub";
   };
diff --git a/pkgs/by-name/ka/kappanhang/package.nix b/pkgs/by-name/ka/kappanhang/package.nix
index a815b1755a99..50c8d8995d2a 100644
--- a/pkgs/by-name/ka/kappanhang/package.nix
+++ b/pkgs/by-name/ka/kappanhang/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
     description = "Remote control for Icom radio transceivers";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     mainProgram = "kappanhang";
   };
 })
diff --git a/pkgs/by-name/li/linux-manual/package.nix b/pkgs/by-name/li/linux-manual/package.nix
index d42d30fe531a..e764f6f0c9a2 100644
--- a/pkgs/by-name/li/linux-manual/package.nix
+++ b/pkgs/by-name/li/linux-manual/package.nix
@@ -56,7 +56,7 @@ stdenv.mkDerivation {
     homepage = "https://kernel.org/";
     description = "Linux kernel API manual pages";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/lp/lpcnet/package.nix b/pkgs/by-name/lp/lpcnet/package.nix
index 8fd8f58bf052..995976616ca1 100644
--- a/pkgs/by-name/lp/lpcnet/package.nix
+++ b/pkgs/by-name/lp/lpcnet/package.nix
@@ -64,10 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Experimental Neural Net speech coding for FreeDV";
     homepage = "https://github.com/drowe67/LPCNet";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      doronbehar
-      mvs
-    ];
+    maintainers = with lib.maintainers; [ doronbehar ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/pr/prctl/package.nix b/pkgs/by-name/pr/prctl/package.nix
index bceefb5496df..72f2ca3faa8c 100644
--- a/pkgs/by-name/pr/prctl/package.nix
+++ b/pkgs/by-name/pr/prctl/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://tracker.debian.org/pkg/prctl";
     changelog = "https://github.com/hikerockies/prctl/blob/v${finalAttrs.version}/ChangeLog";
     mainProgram = "prctl";
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index fe2808eac32b..3307021d2056 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -80,10 +80,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://gitlab.exherbo.org/sydbox/sydbox";
     changelog = "https://gitlab.exherbo.org/sydbox/sydbox/-/blob/${finalAttrs.src.tag}/ChangeLog.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      mvs
-      getchoo
-    ];
+    maintainers = with lib.maintainers; [ getchoo ];
     mainProgram = "syd";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/xn/xnec2c/package.nix b/pkgs/by-name/xn/xnec2c/package.nix
index 78873adc504f..3911a4224ca1 100644
--- a/pkgs/by-name/xn/xnec2c/package.nix
+++ b/pkgs/by-name/xn/xnec2c/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Graphical antenna simulation";
     mainProgram = "xnec2c";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ mvs ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
 
     # Darwin support likely to be fixed upstream in the next release
