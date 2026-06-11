From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove ToxicFrog
Date: Thu, 11 Jun 2026 13:56:58 +0000
Message-ID: <530737.patch.f50afbafc43a@nixpkgs.nixlore.dev>
In-Reply-To: <530737@nixpkgs.nixlore.dev>
References: <530737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530737/commits/f50afbafc43ac9b1cc659d4263158f0b496e1e27
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                | 6 ------
 pkgs/by-name/bl/blitz/package.nix              | 2 +-
 pkgs/by-name/cr/crossfire-arch/package.nix     | 2 +-
 pkgs/by-name/cr/crossfire-client/package.nix   | 2 +-
 pkgs/by-name/cr/crossfire-gridarta/package.nix | 2 +-
 pkgs/by-name/cr/crossfire-jxclient/package.nix | 2 +-
 pkgs/by-name/cr/crossfire-maps/package.nix     | 2 +-
 pkgs/by-name/cr/crossfire-server/package.nix   | 2 +-
 pkgs/by-name/op/openttd-grfcodec/package.nix   | 2 +-
 pkgs/by-name/op/openttd-nml/package.nix        | 2 +-
 10 files changed, 9 insertions(+), 15 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c7ea2f7c7263..d8cf11c82afa 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28288,12 +28288,6 @@
     github = "toXel";
     githubId = 2300709;
   };
-  ToxicFrog = {
-    email = "toxicfrog@ancilla.ca";
-    github = "ToxicFrog";
-    githubId = 90456;
-    name = "Rebecca (Bex) Kelly";
-  };
   toyboot4e = {
     email = "toyboot4e@gmail.com";
     github = "toyboot4e";
diff --git a/pkgs/by-name/bl/blitz/package.nix b/pkgs/by-name/bl/blitz/package.nix
index baecb22da069..6c05d937b410 100644
--- a/pkgs/by-name/bl/blitz/package.nix
+++ b/pkgs/by-name/bl/blitz/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
       lgpl3Plus
     ];
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
     longDescription = ''
       Blitz++ is a C++ class library for scientific computing which provides
       performance on par with Fortran 77/90. It uses template techniques to
diff --git a/pkgs/by-name/cr/crossfire-arch/package.nix b/pkgs/by-name/cr/crossfire-arch/package.nix
index 21bb48e7973d..f0757abf53de 100644
--- a/pkgs/by-name/cr/crossfire-arch/package.nix
+++ b/pkgs/by-name/cr/crossfire-arch/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-client/package.nix b/pkgs/by-name/cr/crossfire-client/package.nix
index 79ac50a254c0..ef821772ee61 100644
--- a/pkgs/by-name/cr/crossfire-client/package.nix
+++ b/pkgs/by-name/cr/crossfire-client/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation {
     homepage = "http://crossfire.real-time.com/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-gridarta/package.nix b/pkgs/by-name/cr/crossfire-gridarta/package.nix
index 3f4b8ab5d15b..cf334fabdad8 100644
--- a/pkgs/by-name/cr/crossfire-gridarta/package.nix
+++ b/pkgs/by-name/cr/crossfire-gridarta/package.nix
@@ -48,6 +48,6 @@ stdenv.mkDerivation {
     homepage = "http://crossfire.real-time.com/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-jxclient/package.nix b/pkgs/by-name/cr/crossfire-jxclient/package.nix
index 70f62541184c..c33183d6e8c9 100644
--- a/pkgs/by-name/cr/crossfire-jxclient/package.nix
+++ b/pkgs/by-name/cr/crossfire-jxclient/package.nix
@@ -68,6 +68,6 @@ stdenv.mkDerivation rec {
     homepage = "http://crossfire.real-time.com/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-maps/package.nix b/pkgs/by-name/cr/crossfire-maps/package.nix
index d48dea09daf4..703a6e3346c9 100644
--- a/pkgs/by-name/cr/crossfire-maps/package.nix
+++ b/pkgs/by-name/cr/crossfire-maps/package.nix
@@ -29,6 +29,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ];
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/cr/crossfire-server/package.nix b/pkgs/by-name/cr/crossfire-server/package.nix
index 0c7d715fe20c..7de376706186 100644
--- a/pkgs/by-name/cr/crossfire-server/package.nix
+++ b/pkgs/by-name/cr/crossfire-server/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation {
     homepage = "http://crossfire.real-time.com/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/op/openttd-grfcodec/package.nix b/pkgs/by-name/op/openttd-grfcodec/package.nix
index a4f5a981fa8b..96f0c021dab9 100644
--- a/pkgs/by-name/op/openttd-grfcodec/package.nix
+++ b/pkgs/by-name/op/openttd-grfcodec/package.nix
@@ -47,6 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Low-level (dis)assembler and linter for OpenTTD GRF files";
     homepage = "http://openttd.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
index 257273eadc2b..abf907009c80 100644
--- a/pkgs/by-name/op/openttd-nml/package.nix
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -34,6 +34,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Compiler for OpenTTD NML files";
     mainProgram = "nmlc";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ ToxicFrog ];
+    maintainers = [ ];
   };
 })
