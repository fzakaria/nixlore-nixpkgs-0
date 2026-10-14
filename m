From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgs/misc/cups/drivers/*: convert all sha256 to hash in fetchurl
Date: Wed, 14 Oct 2026 14:16:07 +0000
Message-ID: <574019.patch.1a32fbfce12d@nixpkgs.nixlore.dev>
In-Reply-To: <574019@nixpkgs.nixlore.dev>
References: <574019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574019/commits/1a32fbfce12df9cf0d7922ff7ad865fff58401a9
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/cups/drivers/brgenml1lpr/default.nix         | 2 +-
 pkgs/misc/cups/drivers/brother/dcp375cw/default.nix    | 4 ++--
 pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix  | 4 ++--
 pkgs/misc/cups/drivers/brother/dcpj785dw/default.nix   | 4 ++--
 pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix | 2 +-
 pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix     | 2 +-
 pkgs/misc/cups/drivers/hl1110/default.nix              | 6 +++---
 pkgs/misc/cups/drivers/hl1210w/default.nix             | 4 ++--
 pkgs/misc/cups/drivers/hl3140cw/default.nix            | 6 +++---
 pkgs/misc/cups/drivers/hll2340dw/default.nix           | 4 ++--
 pkgs/misc/cups/drivers/hll3230cdw/default.nix          | 2 +-
 pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix        | 2 +-
 pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix       | 2 +-
 pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix       | 2 +-
 pkgs/misc/cups/drivers/samsung/1.00.37.nix             | 2 +-
 pkgs/misc/cups/drivers/samsung/4.01.17.nix             | 2 +-
 16 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
index c0dc26a5dfdc..556c2fe7cca7 100644
--- a/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
+++ b/pkgs/misc/cups/drivers/brgenml1lpr/default.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf101123/brgenml1lpr-${version}.i386.deb";
-    sha256 = "0zdvjnrjrz9sba0k525linxp55lr4cyivfhqbkq1c11br2nvy09f";
+    hash = "sha256-LgG/rcgrBBbwXBi6HT0jmZZyu420iDKBWjr9LLOVu30=";
   };
 
   unpackPhase = ''
diff --git a/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix b/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix
index d9394bf6e217..cf1b34fb8ca5 100644
--- a/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/dcp375cw/default.nix
@@ -26,7 +26,7 @@ in
 
     src = fetchurl {
       url = "https://download.brother.com/welcome/dlf005427/dcp375cwlpr-${version}-1.i386.deb";
-      sha256 = "6daf0144b5802ea8da394ca14db0e6f0200d4049545649283791f899b7f7bd26";
+      hash = "sha256-ba8BRLWALqjaOUyhTbDm8CANQElUVkkoN5H4mbf3vSY=";
     };
 
     nativeBuildInputs = [
@@ -83,7 +83,7 @@ in
 
     src = fetchurl {
       url = "https://download.brother.com/welcome/dlf005429/dcp375cwcupswrapper-${version}-1.i386.deb";
-      sha256 = "9a255728b595d2667b2caf9d0d332b677e1a6829a3ec1ed6d4e900a44069cf2d";
+      hash = "sha256-miVXKLWV0mZ7LK+dDTMrZ34aaCmj7B7W1OkApEBpzy0=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix b/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
index 52e71502de48..1c887a031044 100644
--- a/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/dcp9020cdw/default.nix
@@ -26,7 +26,7 @@ in
 
     src = fetchurl {
       url = "https://download.brother.com/welcome/dlf100441/dcp9020cdwlpr-${version}-1.i386.deb";
-      sha256 = "1z6nma489s0a0b0a8wyg38yxanz4k99dg29fyjs4jlprsvmwk56y";
+      hash = "sha256-3pTJ69b5Ukm09C6J11Ka5FvVPRrPc6TAAgrohIiq1vw=";
     };
 
     nativeBuildInputs = [
@@ -83,7 +83,7 @@ in
 
     src = fetchurl {
       url = "https://download.brother.com/welcome/dlf100443/dcp9020cdwcupswrapper-${version}-1.i386.deb";
-      sha256 = "04yqm1qv9p4hgp1p6mqq4siygl4056s6flv6kqln8mvmcr8zaq1s";
+      hash = "sha256-OmD1UWZ1V2QpnmZTZ7QpgNDnoyYYV3PDfZDctHGo2BM=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/brother/dcpj785dw/default.nix b/pkgs/misc/cups/drivers/brother/dcpj785dw/default.nix
index ad7068ae6b18..80e717528ce4 100644
--- a/pkgs/misc/cups/drivers/brother/dcpj785dw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/dcpj785dw/default.nix
@@ -28,7 +28,7 @@ in
     src = fetchurl {
 
       url = "https://download.brother.com/welcome/dlf102774/${model}lpr-1.0.0-0.i386.deb";
-      sha256 = "sha256-EXUN69YJEz1M0ADEF+0uZ+hdMgIiXChwtf+NzeFk7j0=";
+      hash = "sha256-EXUN69YJEz1M0ADEF+0uZ+hdMgIiXChwtf+NzeFk7j0=";
     };
 
     nativeBuildInputs = [
@@ -86,7 +86,7 @@ in
 
     src = fetchurl {
       url = "https://download.brother.com/welcome/dlf102775/${model}cupswrapper-1.0.0-0.i386.deb";
-      sha256 = "sha256-JrYn9UlQr48HlETUmsNRq4oNPwtSiTFCsOuPMJ2kzSU=";
+      hash = "sha256-JrYn9UlQr48HlETUmsNRq4oNPwtSiTFCsOuPMJ2kzSU=";
     };
 
     nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
index a9f1900b1bc2..faaf74c8b57c 100644
--- a/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
+++ b/pkgs/misc/cups/drivers/brother/mfcl3770cdw/default.nix
@@ -18,7 +18,7 @@ let
   version = "1.0.2-0";
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf103935/${model}pdrv-${version}.i386.deb";
-    sha256 = "09fhbzhpjymhkwxqyxzv24b06ybmajr6872yp7pri39595mhrvay";
+    hash = "sha256-Xu0Ma0kljZjvuV4cZLJUdXkDFhH7d487n7B6eeFf0CU=";
   };
   reldir = "opt/brother/Printers/${model}/";
 
diff --git a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
index 4eb454cacdbd..cb04d72d16f7 100644
--- a/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
+++ b/pkgs/misc/cups/drivers/cnijfilter_2_80/default.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://gdlp01.c-wss.com/gds/1/0100000841/01/cnijfilter-common-2.80-1.tar.gz";
-    sha256 = "06s9nl155yxmx56056y22kz1p5b2sb5fhr3gf4ddlczjkd1xch53";
+    hash = "sha256-o0DWQ5vyM9oacW9k6MrSYpUb/hTCmwJM6bX7UgK1SRs=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/hl1110/default.nix b/pkgs/misc/cups/drivers/hl1110/default.nix
index 9900ad498171..3e618fdf378c 100644
--- a/pkgs/misc/cups/drivers/hl1110/default.nix
+++ b/pkgs/misc/cups/drivers/hl1110/default.nix
@@ -17,16 +17,16 @@ let
   version = "3.0.1-1";
   cupsdeb = fetchurl {
     url = "http://download.brother.com/welcome/dlf100421/hl1110cupswrapper-${version}.i386.deb";
-    sha256 = "a87880f4ece764a724411b5b24d15d1b912f6ffc6ecbfd9fac4cd5eda13d2eb7";
+    hash = "sha256-qHiA9OznZKckQRtbJNFdG5Evb/xuy/2frEzV7aE9Lrc=";
   };
   srcdir = "hl1110cupswrapper-GPL_src-${version}";
   cupssrc = fetchurl {
     url = "http://download.brother.com/welcome/dlf100422/${srcdir}.tar.gz";
-    sha256 = "be1dce6a4608cb253b0b382db30bf5885da46b010e8eb595b15c435e2487761c";
+    hash = "sha256-vh3OakYIyyU7Czgtswv1iF2kawEOjrWVsVxDXiSHdhw=";
   };
   lprdeb = fetchurl {
     url = "http://download.brother.com/welcome/dlf100419/hl1110lpr-${version}.i386.deb";
-    sha256 = "5af241782a0d500d7f47e06ea43d61127f4019b5b1c6e68b4c1cb4521a742c22";
+    hash = "sha256-WvJBeCoNUA1/R+BupD1hEn9AGbWxxuaLTBy0Uhp0LCI=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/misc/cups/drivers/hl1210w/default.nix b/pkgs/misc/cups/drivers/hl1210w/default.nix
index 9dbe1ffe56a7..13008babcea7 100644
--- a/pkgs/misc/cups/drivers/hl1210w/default.nix
+++ b/pkgs/misc/cups/drivers/hl1210w/default.nix
@@ -18,11 +18,11 @@ let
   version = "3.0.1-1";
   cupsdeb = fetchurl {
     url = "https://download.brother.com/welcome/dlf101546/hl1210wcupswrapper-${version}.i386.deb";
-    sha256 = "0395mnw6c7qpjgjch9in5q9p2fjdqvz9bwfwp6q1hzhs08ryk7w0";
+    hash = "sha256-gJ/pMwIafhiwudzxlf7GTTpxEy42JsjkkxcfZritJQ0=";
   };
   lprdeb = fetchurl {
     url = "https://download.brother.com/welcome/dlf101547/hl1210wlpr-${version}.i386.deb";
-    sha256 = "1sl3g2cd4a2gygryrr27ax3qaa65cbirz3kzskd8afkwqpmjyv7j";
+    hash = "sha256-8mwv68V8OoXa1H+On+NixSiFR1dH5Ozz808o0ph4g+o=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/misc/cups/drivers/hl3140cw/default.nix b/pkgs/misc/cups/drivers/hl3140cw/default.nix
index 01bf330149df..13e801d1d480 100644
--- a/pkgs/misc/cups/drivers/hl3140cw/default.nix
+++ b/pkgs/misc/cups/drivers/hl3140cw/default.nix
@@ -17,16 +17,16 @@ let
   version = "1.1.4-0";
   cupsdeb = fetchurl {
     url = "https://download.brother.com/welcome/dlf007070/hl3140cwcupswrapper-${version}.i386.deb";
-    sha256 = "a76281828ca6ee86c63034673577fadcf5f24e8ed003213bdbb6bf47a7aced6f";
+    hash = "sha256-p2KBgoym7obGMDRnNXf63PXyTo7QAyE727a/R6es7W8=";
   };
   srcdir = "hl3140cw_cupswrapper_GPL_source_${version}";
   cupssrc = fetchurl {
     url = "https://download.brother.com/welcome/dlf006740/${srcdir}.tar.gz";
-    sha256 = "1wp85rbvbar6rqqkaffymxjpls6jx9m9230dlrpqwy5akiaxf0rl";
+    hash = "sha256-NAPXVZyqeI5vpg0MkWrq0mh6Za/eOTUxziartVcu6PI=";
   };
   lprdeb = fetchurl {
     url = "https://support.brother.com/g/b/files/dlf/dlf007068/hl3140cwlpr-1.1.2-1.i386.deb";
-    sha256 = "601f392b52ed7080f71b780181823bb8f6abfd0591146b452ba1f23e21f9f865";
+    hash = "sha256-YB85K1LtcID3G3gBgYI7uPar/QWRFGtFK6HyPiH5+GU=";
   };
 in
 stdenv.mkDerivation {
diff --git a/pkgs/misc/cups/drivers/hll2340dw/default.nix b/pkgs/misc/cups/drivers/hll2340dw/default.nix
index adb9db434d98..77b52504a242 100644
--- a/pkgs/misc/cups/drivers/hll2340dw/default.nix
+++ b/pkgs/misc/cups/drivers/hll2340dw/default.nix
@@ -19,12 +19,12 @@ let
   version = "3.2.0-1";
   lprdeb = fetchurl {
     url = "https://download.brother.com/welcome/dlf101912/hll2340dlpr-${version}.i386.deb";
-    sha256 = "c0ae98b49b462cd8fbef445550f2177ce9d8bf627c904e182daa8cbaf8781e50";
+    hash = "sha256-wK6YtJtGLNj770RVUPIXfOnYv2J8kE4YLaqMuvh4HlA=";
   };
 
   cupsdeb = fetchurl {
     url = "https://download.brother.com/welcome/dlf101913/hll2340dcupswrapper-${version}.i386.deb";
-    sha256 = "8aa24a6a825e3a4d5b51778cb46fe63032ec5a731ace22f9ef2b0ffcc2033cc9";
+    hash = "sha256-iqJKaoJeOk1bUXeMtG/mMDLsWnMaziL57ysP/MIDPMk=";
   };
 
 in
diff --git a/pkgs/misc/cups/drivers/hll3230cdw/default.nix b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
index f954eee5cf65..72172daf1250 100644
--- a/pkgs/misc/cups/drivers/hll3230cdw/default.nix
+++ b/pkgs/misc/cups/drivers/hll3230cdw/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   version = "1.0.2";
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf103925/hll3230cdwpdrv-${version}-0.i386.deb";
-    sha256 = "9d49abc584bf22bc381510618a34107ead6ab14562b51831fefd6009947aa5a9";
+    hash = "sha256-nUmrxYS/Irw4FRBhijQQfq1qsUVitRgx/v1gCZR6pak=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
index b865e9adb2c1..356369bdbe0d 100644
--- a/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcj470dwlpr/default.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf006843/mfcj470dwlpr-${version}.i386.deb";
-    sha256 = "7202dd895d38d50bb767080f2995ed350eed99bc2b7871452c3c915c8eefc30a";
+    hash = "sha256-cgLdiV041Qu3ZwgPKZXtNQ7tmbwreHFFLDyRXI7vwwo=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix b/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
index 5a42ba4ef296..7d8ebb3a3596 100644
--- a/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcj6510dwlpr/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf006614/mfcj6510dwlpr-${version}.i386.deb";
-    sha256 = "1ccvx393pqavsgzd8igrzlin5jrsf01d3acyvwqd1d0yz5jgqy6d";
+    hash = "sha256-zXj8ZPketNAw356p0QJwOstiI/35RdT+01vhO9Lom7E=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix b/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
index 2370ec711f35..0d07ada1e274 100644
--- a/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
+++ b/pkgs/misc/cups/drivers/mfcl2700dnlpr/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://download.brother.com/welcome/dlf102085/${pname}-${version}.i386.deb";
-    sha256 = "170qdzxlqikzvv2wphvfb37m19mn13az4aj88md87ka3rl5knk4m";
+    hash = "sha256-lUw7C81DzYNaRUgq8tUItqZQz1huw8vF3n9GTPtvGJw=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/misc/cups/drivers/samsung/1.00.37.nix b/pkgs/misc/cups/drivers/samsung/1.00.37.nix
index 09a45716973c..ce5cd59a1096 100644
--- a/pkgs/misc/cups/drivers/samsung/1.00.37.nix
+++ b/pkgs/misc/cups/drivers/samsung/1.00.37.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "1.00.37";
 
   src = fetchurl {
-    sha256 = "0r66l9zp0p1qgakh4j08hynwsr4lsgq5yrpxyr0x4ldvl0z2b1bb";
+    hash = "sha256-a4UlPqC7UdJB9v1mX/DTlGTNrYcISAKnejhccH+ixmQ=";
     url = "https://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
   };
 
diff --git a/pkgs/misc/cups/drivers/samsung/4.01.17.nix b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
index 1a0144501708..c5a6c0a41476 100644
--- a/pkgs/misc/cups/drivers/samsung/4.01.17.nix
+++ b/pkgs/misc/cups/drivers/samsung/4.01.17.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://www.bchemnet.com/suldr/driver/UnifiedLinuxDriver-${finalAttrs.version}.tar.gz";
-    sha256 = "1vv3pzvqpg1dq3xjr8161x2yp3v7ca75vil56ranhw5pkjwq66x0";
+    hash = "sha256-oBuDuZy3cGhVNoXGXY5iZ4/rRQ8moCz7wC28i/e/Y+8=";
   };
 
   nativeBuildInputs = [ patchPpdFilesHook ];
