From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/29] maintainers: drop mounium
Date: Tue, 25 Nov 2025 18:48:36 +0000
Message-ID: <465018.patch.35de79b80a27@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/35de79b80a27d3c00227ad925218324e8749fc29
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2018.
---
 maintainers/maintainer-list.nix                 | 6 ------
 pkgs/by-name/fe/fehlstart/package.nix           | 1 -
 pkgs/by-name/jm/jmol/package.nix                | 1 -
 pkgs/by-name/ma/materia-theme/package.nix       | 1 -
 pkgs/data/icons/maia-icon-theme/default.nix     | 1 -
 pkgs/development/python-modules/pmw/default.nix | 1 -
 6 files changed, 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cd9e98350004..746a271b147a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17549,12 +17549,6 @@
     matrix = "@motiejus:jakstys.lt";
     name = "Motiejus Jakštys";
   };
-  mounium = {
-    email = "muoniurn@gmail.com";
-    github = "Mounium";
-    githubId = 20026143;
-    name = "Katona László";
-  };
   mpcsh = {
     email = "m@mpc.sh";
     github = "mpcsh";
diff --git a/pkgs/by-name/fe/fehlstart/package.nix b/pkgs/by-name/fe/fehlstart/package.nix
index 175a6ebf7921..730d8155ab28 100644
--- a/pkgs/by-name/fe/fehlstart/package.nix
+++ b/pkgs/by-name/fe/fehlstart/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation {
     description = "Small desktop application launcher with reasonable memory footprint";
     homepage = "https://codeberg.org/Chuvok/fehlstart";
     license = lib.licenses.gpl3Only;
-    maintainers = [ lib.maintainers.mounium ];
     platforms = lib.platforms.linux;
     mainProgram = "fehlstart";
   };
diff --git a/pkgs/by-name/jm/jmol/package.nix b/pkgs/by-name/jm/jmol/package.nix
index 5dba2189b2c8..4076550ebeb6 100644
--- a/pkgs/by-name/jm/jmol/package.nix
+++ b/pkgs/by-name/jm/jmol/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation rec {
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.lgpl2;
     platforms = platforms.all;
-    maintainers = with maintainers; [ mounium ];
     teams = [ teams.sage ];
   };
 }
diff --git a/pkgs/by-name/ma/materia-theme/package.nix b/pkgs/by-name/ma/materia-theme/package.nix
index b5363da9f2b4..f772a995ba23 100644
--- a/pkgs/by-name/ma/materia-theme/package.nix
+++ b/pkgs/by-name/ma/materia-theme/package.nix
@@ -50,6 +50,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/nana-4/materia-theme";
     license = licenses.gpl2Only;
     platforms = platforms.all;
-    maintainers = [ maintainers.mounium ];
   };
 }
diff --git a/pkgs/data/icons/maia-icon-theme/default.nix b/pkgs/data/icons/maia-icon-theme/default.nix
index 295f595a57b1..2d087781d1ba 100644
--- a/pkgs/data/icons/maia-icon-theme/default.nix
+++ b/pkgs/data/icons/maia-icon-theme/default.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation {
     description = "Icons based on Breeze and Super Flat Remix";
     homepage = "https://gitlab.manjaro.org/artwork/themes/maia";
     license = licenses.lgpl3;
-    maintainers = with maintainers; [ mounium ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/development/python-modules/pmw/default.nix b/pkgs/development/python-modules/pmw/default.nix
index 98988926b21e..292fd677114e 100644
--- a/pkgs/development/python-modules/pmw/default.nix
+++ b/pkgs/development/python-modules/pmw/default.nix
@@ -25,6 +25,5 @@ buildPythonPackage rec {
     description = "Toolkit for building high-level compound widgets in Python using the Tkinter module";
     homepage = "https://pmw.sourceforge.net/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ mounium ];
   };
 }
