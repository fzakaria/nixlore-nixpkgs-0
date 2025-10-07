From: "L-as" <22075344+L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] maintainers: drop l-as
Date: Tue, 07 Oct 2025 17:42:55 +0000
Message-ID: <449581.patch.3ca51d457168@nixpkgs.nixlore.dev>
In-Reply-To: <449581@nixpkgs.nixlore.dev>
References: <449581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449581/commits/3ca51d457168e52d71acec12bdb7f206d8b99133
X-GitHub-Login: Sander-Mirck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   | 8 --------
 pkgs/by-name/al/alliance/package.nix              | 2 +-
 pkgs/by-name/al/alsa-firmware/package.nix         | 2 +-
 pkgs/by-name/al/alsa-lib/package.nix              | 2 +-
 pkgs/by-name/ch/chez-racket/shared.nix            | 2 +-
 pkgs/by-name/fr/freeimage/package.nix             | 2 +-
 pkgs/development/python-modules/migen/default.nix | 2 +-
 7 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index abdcc8560077..0cff0255031f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14158,14 +14158,6 @@
 
     keys = [ { fingerprint = "5A9A 1C9B 2369 8049 3B48  CF5B 81A1 5409 4816 2372"; } ];
   };
-  l-as = {
-    email = "las@protonmail.ch";
-    matrix = "@Las:matrix.org";
-    github = "L-as";
-    githubId = 22075344;
-    keys = [ { fingerprint = "A093 EA17 F450 D4D1 60A0  1194 AC45 8A7D 1087 D025"; } ];
-    name = "Las Safin";
-  };
   l0b0 = {
     email = "victor@engmark.name";
     github = "l0b0";
diff --git a/pkgs/by-name/al/alliance/package.nix b/pkgs/by-name/al/alliance/package.nix
index 1b6ab31d2318..fe56e205ed8f 100644
--- a/pkgs/by-name/al/alliance/package.nix
+++ b/pkgs/by-name/al/alliance/package.nix
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
     description = "(deprecated) Complete set of free CAD tools and portable libraries for VLSI design";
     homepage = "http://coriolis.lip6.fr/";
     license = with licenses; gpl2Plus;
-    maintainers = with maintainers; [ l-as ];
+    maintainers = [ ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/by-name/al/alsa-firmware/package.nix b/pkgs/by-name/al/alsa-firmware/package.nix
index f9b04d0c0a5d..9950b4933b0e 100644
--- a/pkgs/by-name/al/alsa-firmware/package.nix
+++ b/pkgs/by-name/al/alsa-firmware/package.nix
@@ -57,6 +57,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Soundcard firmwares from the alsa project";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ l-as ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/al/alsa-lib/package.nix b/pkgs/by-name/al/alsa-lib/package.nix
index 8f564b7e6b59..d0768cf443e3 100644
--- a/pkgs/by-name/al/alsa-lib/package.nix
+++ b/pkgs/by-name/al/alsa-lib/package.nix
@@ -60,6 +60,6 @@ stdenv.mkDerivation (finalAttrs: {
       "alsa-topology"
     ];
     platforms = with lib.platforms; linux ++ freebsd;
-    maintainers = with lib.maintainers; [ l-as ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ch/chez-racket/shared.nix b/pkgs/by-name/ch/chez-racket/shared.nix
index 5e80c2ff7a5d..752dde048323 100644
--- a/pkgs/by-name/ch/chez-racket/shared.nix
+++ b/pkgs/by-name/ch/chez-racket/shared.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation (
       description = "Fork of Chez Scheme for Racket";
       homepage = "https://github.com/racket/ChezScheme";
       license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ l-as ];
+      maintainers = [ ];
       platforms = lib.platforms.unix;
     };
   }
diff --git a/pkgs/by-name/fr/freeimage/package.nix b/pkgs/by-name/fr/freeimage/package.nix
index 62206be74b30..e541840df2b5 100644
--- a/pkgs/by-name/fr/freeimage/package.nix
+++ b/pkgs/by-name/fr/freeimage/package.nix
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
       "CVE-2019-12214"
       "CVE-2019-12212"
     ];
-    maintainers = with lib.maintainers; [ l-as ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
   };
 })
diff --git a/pkgs/development/python-modules/migen/default.nix b/pkgs/development/python-modules/migen/default.nix
index a4b1b1ed233c..8a1bd653342b 100644
--- a/pkgs/development/python-modules/migen/default.nix
+++ b/pkgs/development/python-modules/migen/default.nix
@@ -34,6 +34,6 @@ buildPythonPackage {
     description = "Python toolbox for building complex digital hardware";
     homepage = "https://m-labs.hk/migen";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ l-as ];
+    maintainers = [ ];
   };
 }
