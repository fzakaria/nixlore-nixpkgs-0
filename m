From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] lib.licenses: add licenses used in nixpkgs
Date: Sat, 04 Oct 2025 14:57:56 +0000
Message-ID: <448555.patch.3e8895f98172@nixpkgs.nixlore.dev>
In-Reply-To: <448555@nixpkgs.nixlore.dev>
References: <448555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448555/commits/3e8895f981727f142437ad6cdc30199467ffb5ae
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix | 50 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index df72299db658..3b2c368b9ba5 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -167,6 +167,11 @@ lib.mapAttrs mkLicense (
       fullName = "Apache License 2.0";
     };
 
+    baekmuk = {
+      spdxId = "Baekmuk";
+      fullName = "Baekmuk License";
+    };
+
     bitstreamVera = {
       spdxId = "Bitstream-Vera";
       fullName = "Bitstream Vera Font License";
@@ -182,6 +187,11 @@ lib.mapAttrs mkLicense (
       fullName = " BitTorrent Open Source License v1.1";
     };
 
+    boehmGC = {
+      spdxId = "Boehm-GC";
+      fullName = "Boehm-Demers-Weiser GC License";
+    };
+
     bola11 = {
       url = "https://blitiri.com.ar/p/bola/";
       fullName = "Buena Onda License Agreement 1.1";
@@ -586,6 +596,11 @@ lib.mapAttrs mkLicense (
       free = false;
     };
 
+    fontException = {
+      spdxId = "Font-exception-2.0";
+      fullName = "Font exception 2.0";
+    };
+
     fraunhofer-fdk = {
       fullName = "Fraunhofer FDK AAC Codec Library";
       spdxId = "FDK-AAC";
@@ -595,6 +610,11 @@ lib.mapAttrs mkLicense (
       fullName = "Unspecified free software license";
     };
 
+    freeimage = {
+      spdxId = "FreeImage";
+      fullName = "FreeImage Public License v1.0";
+    };
+
     fsl11Mit = {
       fullName = "Functional Source License, Version 1.1, MIT Future License";
       spdxId = "FSL-1.1-MIT";
@@ -766,6 +786,11 @@ lib.mapAttrs mkLicense (
       free = false;
     };
 
+    interbase = {
+      spdxId = "Interbase-1.0";
+      fullName = "Interbase Public License v1.0";
+    };
+
     ipa = {
       spdxId = "IPA";
       fullName = "IPA Font License";
@@ -1042,6 +1067,11 @@ lib.mapAttrs mkLicense (
       redistributable = true; # Only if used in Netdata products.
     };
 
+    ngpl = {
+      spdxId = "NGPL";
+      fullName = "Nethack General Public License";
+    };
+
     nistSoftware = {
       spdxId = "NIST-Software";
       fullName = "NIST Software License";
@@ -1134,6 +1164,11 @@ lib.mapAttrs mkLicense (
       fullName = "Open Software License 3.0";
     };
 
+    paratype = {
+      fullName = "ParaType Free Font Licensing Agreement";
+      url = "https://web.archive.org/web/20161209023955/http://www.paratype.ru/public/pt_openlicense_eng.asp";
+    };
+
     parity70 = {
       spdxId = "Parity-7.0.0";
       fullName = "Parity Public License 7.0.0";
@@ -1262,6 +1297,11 @@ lib.mapAttrs mkLicense (
       redistributable = false; # only free to redistribute "for non-commercial purposes"
     };
 
+    tcpWrappers = {
+      spdxId = "TCP-wrappers";
+      fullName = "TCP Wrappers License";
+    };
+
     teamspeak = {
       fullName = "Teamspeak client license";
       url = "https://www.teamspeak.com/en/privacy-and-terms/";
@@ -1309,6 +1349,11 @@ lib.mapAttrs mkLicense (
       # https://github.com/spdx/license-list-XML/issues/2757
     };
 
+    torque11 = {
+      spdxId = "TORQUE-1.1";
+      fullName = "TORQUE v2.5+ Software License v1.1";
+    };
+
     tsl = {
       shortName = "TSL";
       fullName = "Timescale License Agreegment";
@@ -1449,6 +1494,11 @@ lib.mapAttrs mkLicense (
       fullName = "X11 License";
     };
 
+    xerox = {
+      spdxId = "Xerox";
+      fullName = "Xerox License";
+    };
+
     xfig = {
       spdxId = "Xfig";
       fullName = "xfig";
