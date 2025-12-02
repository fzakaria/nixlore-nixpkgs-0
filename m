From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] various: remove ekleog as maintainer
Date: Tue, 02 Dec 2025 20:48:28 +0000
Message-ID: <467259.patch.87ef698601fc@nixpkgs.nixlore.dev>
In-Reply-To: <467259@nixpkgs.nixlore.dev>
References: <467259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467259/commits/87ef698601fca2cfe46d463b53ba512efdefd5f9
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reacted to 0 out of 38 maintainer pings in the least 180 days. Reducing
maintainership to the packages most important to them.
---
 nixos/modules/security/dhparams.nix             | 1 -
 nixos/modules/services/mail/dkimproxy-out.nix   | 1 -
 nixos/modules/services/mail/rss2email.nix       | 1 -
 nixos/modules/services/networking/redsocks.nix  | 1 -
 pkgs/by-name/ca/cargo-fuzz/package.nix          | 1 -
 pkgs/by-name/ca/cargo-nextest/package.nix       | 1 -
 pkgs/by-name/dk/dkimproxy/package.nix           | 1 -
 pkgs/by-name/gi/gir-rs/package.nix              | 1 -
 pkgs/by-name/gl/global-platform-pro/package.nix | 1 -
 pkgs/by-name/kc/kcov/package.nix                | 1 -
 pkgs/by-name/md/mdadm4/package.nix              | 1 -
 pkgs/by-name/nh/nheko/package.nix               | 1 -
 pkgs/by-name/op/opensmtpd/package.nix           | 1 -
 pkgs/by-name/qm/qmk-udev-rules/package.nix      | 1 -
 pkgs/by-name/qm/qmk/package.nix                 | 4 +---
 pkgs/by-name/re/redsocks/package.nix            | 1 -
 pkgs/by-name/rs/rss2email/package.nix           | 1 -
 pkgs/by-name/wa/wabt/package.nix                | 1 -
 pkgs/servers/mail/system-sendmail/default.nix   | 1 -
 19 files changed, 1 insertion(+), 21 deletions(-)

diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
index ed00c3ada42f..7ec3cab55c99 100644
--- a/nixos/modules/security/dhparams.nix
+++ b/nixos/modules/security/dhparams.nix
@@ -206,5 +206,4 @@ in
     ) cfg.params;
   };
 
-  meta.maintainers = with lib.maintainers; [ ekleog ];
 }
diff --git a/nixos/modules/services/mail/dkimproxy-out.nix b/nixos/modules/services/mail/dkimproxy-out.nix
index 2fefcd6b68a2..94af3aafdbb8 100644
--- a/nixos/modules/services/mail/dkimproxy-out.nix
+++ b/nixos/modules/services/mail/dkimproxy-out.nix
@@ -119,5 +119,4 @@ in
       };
     };
 
-  meta.maintainers = with lib.maintainers; [ ekleog ];
 }
diff --git a/nixos/modules/services/mail/rss2email.nix b/nixos/modules/services/mail/rss2email.nix
index e67ca27dadfe..57f62bcfccfe 100644
--- a/nixos/modules/services/mail/rss2email.nix
+++ b/nixos/modules/services/mail/rss2email.nix
@@ -148,5 +148,4 @@ in
     };
   };
 
-  meta.maintainers = with lib.maintainers; [ ekleog ];
 }
diff --git a/nixos/modules/services/networking/redsocks.nix b/nixos/modules/services/networking/redsocks.nix
index 852dcc8ff431..2b46fda95420 100644
--- a/nixos/modules/services/networking/redsocks.nix
+++ b/nixos/modules/services/networking/redsocks.nix
@@ -292,5 +292,4 @@ in
       ) cfg.redsocks;
     };
 
-  meta.maintainers = with lib.maintainers; [ ekleog ];
 }
diff --git a/pkgs/by-name/ca/cargo-fuzz/package.nix b/pkgs/by-name/ca/cargo-fuzz/package.nix
index 755648279144..367d2319b7c4 100644
--- a/pkgs/by-name/ca/cargo-fuzz/package.nix
+++ b/pkgs/by-name/ca/cargo-fuzz/package.nix
@@ -28,7 +28,6 @@ rustPlatform.buildRustPackage rec {
       asl20
     ];
     maintainers = with maintainers; [
-      ekleog
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/ca/cargo-nextest/package.nix b/pkgs/by-name/ca/cargo-nextest/package.nix
index 32cba7c2542b..1708d4974b12 100644
--- a/pkgs/by-name/ca/cargo-nextest/package.nix
+++ b/pkgs/by-name/ca/cargo-nextest/package.nix
@@ -45,7 +45,6 @@ rustPlatform.buildRustPackage rec {
       asl20
     ];
     maintainers = with maintainers; [
-      ekleog
       matthiasbeyer
     ];
   };
diff --git a/pkgs/by-name/dk/dkimproxy/package.nix b/pkgs/by-name/dk/dkimproxy/package.nix
index 770e61e4f336..fd7f69a72304 100644
--- a/pkgs/by-name/dk/dkimproxy/package.nix
+++ b/pkgs/by-name/dk/dkimproxy/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation rec {
     description = "SMTP-proxy that signs and/or verifies emails";
     homepage = "https://dkimproxy.sourceforge.net/";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.ekleog ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/gi/gir-rs/package.nix b/pkgs/by-name/gi/gir-rs/package.nix
index d2f49f131d73..fd8ed62e6755 100644
--- a/pkgs/by-name/gi/gir-rs/package.nix
+++ b/pkgs/by-name/gi/gir-rs/package.nix
@@ -30,7 +30,6 @@ rustPlatform.buildRustPackage {
     description = "Tool to generate rust bindings and user API for glib-based libraries";
     homepage = "https://github.com/gtk-rs/gir/";
     license = with licenses; [ mit ];
-    maintainers = with maintainers; [ ekleog ];
     mainProgram = "gir";
   };
 }
diff --git a/pkgs/by-name/gl/global-platform-pro/package.nix b/pkgs/by-name/gl/global-platform-pro/package.nix
index 02278f4ac9b2..f44bb13b4ca0 100644
--- a/pkgs/by-name/gl/global-platform-pro/package.nix
+++ b/pkgs/by-name/gl/global-platform-pro/package.nix
@@ -84,7 +84,6 @@ maven.buildMavenPackage rec {
       binaryBytecode # deps
     ];
     license = with licenses; [ lgpl3 ];
-    maintainers = with maintainers; [ ekleog ];
     mainProgram = "gp";
   };
 }
diff --git a/pkgs/by-name/kc/kcov/package.nix b/pkgs/by-name/kc/kcov/package.nix
index cab93025030b..221bf6fed279 100644
--- a/pkgs/by-name/kc/kcov/package.nix
+++ b/pkgs/by-name/kc/kcov/package.nix
@@ -87,7 +87,6 @@ let
 
       maintainers = with maintainers; [
         gal_bolle
-        ekleog
       ];
       platforms = platforms.linux;
     };
diff --git a/pkgs/by-name/md/mdadm4/package.nix b/pkgs/by-name/md/mdadm4/package.nix
index f2d69266ac17..b8b604216092 100644
--- a/pkgs/by-name/md/mdadm4/package.nix
+++ b/pkgs/by-name/md/mdadm4/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation rec {
     homepage = "https://git.kernel.org/pub/scm/utils/mdadm/mdadm.git";
     license = licenses.gpl2Plus;
     mainProgram = "mdadm";
-    maintainers = with maintainers; [ ekleog ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/nh/nheko/package.nix b/pkgs/by-name/nh/nheko/package.nix
index cd012dbd780b..8745ef3a950d 100644
--- a/pkgs/by-name/nh/nheko/package.nix
+++ b/pkgs/by-name/nh/nheko/package.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.gpl3Plus;
     mainProgram = "nheko";
     maintainers = with maintainers; [
-      ekleog
       fpletz
       rebmit
       rnhmjoj
diff --git a/pkgs/by-name/op/opensmtpd/package.nix b/pkgs/by-name/op/opensmtpd/package.nix
index 3304486a8919..f952a4b00361 100644
--- a/pkgs/by-name/op/opensmtpd/package.nix
+++ b/pkgs/by-name/op/opensmtpd/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
     maintainers = with maintainers; [
       obadz
-      ekleog
       vifino
     ];
   };
diff --git a/pkgs/by-name/qm/qmk-udev-rules/package.nix b/pkgs/by-name/qm/qmk-udev-rules/package.nix
index 5f4efb3b8593..95a9f117e287 100644
--- a/pkgs/by-name/qm/qmk-udev-rules/package.nix
+++ b/pkgs/by-name/qm/qmk-udev-rules/package.nix
@@ -40,6 +40,5 @@ stdenv.mkDerivation rec {
     description = "Official QMK udev rules list";
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ ekleog ];
   };
 }
diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index f327ef2d4931..bb55ca9ae9c2 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -77,9 +77,7 @@ python3.pkgs.buildPythonApplication rec {
       - ... and many more!
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [
-      ekleog
-    ];
+    maintainers = [ ];
     mainProgram = "qmk";
   };
 }
diff --git a/pkgs/by-name/re/redsocks/package.nix b/pkgs/by-name/re/redsocks/package.nix
index cc63ba8bd3d4..fcd4ccc66b3d 100644
--- a/pkgs/by-name/re/redsocks/package.nix
+++ b/pkgs/by-name/re/redsocks/package.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
     description = "Transparent redirector of any TCP connection to proxy";
     homepage = "https://darkk.net.ru/redsocks/";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.ekleog ];
     platforms = lib.platforms.linux;
     mainProgram = "redsocks";
   };
diff --git a/pkgs/by-name/rs/rss2email/package.nix b/pkgs/by-name/rs/rss2email/package.nix
index 3ad52d6d5d7d..5e31a86deb2d 100644
--- a/pkgs/by-name/rs/rss2email/package.nix
+++ b/pkgs/by-name/rs/rss2email/package.nix
@@ -75,7 +75,6 @@ python3Packages.buildPythonApplication rec {
     description = "Tool that converts RSS/Atom newsfeeds to email";
     homepage = "https://pypi.python.org/pypi/rss2email";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ ekleog ];
     mainProgram = "r2e";
   };
   passthru.tests = {
diff --git a/pkgs/by-name/wa/wabt/package.nix b/pkgs/by-name/wa/wabt/package.nix
index 3474ffb569d4..83b1fb8beb8a 100644
--- a/pkgs/by-name/wa/wabt/package.nix
+++ b/pkgs/by-name/wa/wabt/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://github.com/WebAssembly/wabt";
     license = licenses.asl20;
-    maintainers = with maintainers; [ ekleog ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/servers/mail/system-sendmail/default.nix b/pkgs/servers/mail/system-sendmail/default.nix
index 3bef265103eb..352f7d9d5efe 100644
--- a/pkgs/servers/mail/system-sendmail/default.nix
+++ b/pkgs/servers/mail/system-sendmail/default.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
       A sendmail wrapper that calls the system sendmail. Do not install as system-wide sendmail!
     '';
     platforms = platforms.unix;
-    maintainers = with maintainers; [ ekleog ];
     mainProgram = "sendmail";
   };
 }
