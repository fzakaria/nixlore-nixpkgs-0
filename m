From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop tfmoraes
Date: Sun, 21 Sep 2025 16:25:53 +0000
Message-ID: <445007.patch.85f8f3f22675@nixpkgs.nixlore.dev>
In-Reply-To: <445007@nixpkgs.nixlore.dev>
References: <445007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445007/commits/85f8f3f2267509dae8beb072e31d159adfb9b4b2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Last active in January 2024.
---
 maintainers/maintainer-list.nix                      | 5 -----
 pkgs/by-name/op/openvino/package.nix                 | 1 -
 pkgs/by-name/wx/wxGTK31/package.nix                  | 1 -
 pkgs/by-name/wx/wxGTK32/package.nix                  | 1 -
 pkgs/by-name/wx/wxwidgets_3_3/package.nix            | 1 -
 pkgs/by-name/ze/zettlr/package.nix                   | 1 -
 pkgs/development/libraries/gdcm/default.nix          | 1 -
 pkgs/development/python-modules/pypubsub/default.nix | 1 -
 8 files changed, 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4adac94f9526..22b707fe2170 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -25536,11 +25536,6 @@
     github = "tfkhdyt";
     githubId = 47195537;
   };
-  tfmoraes = {
-    name = "Thiago Franco de Moraes";
-    github = "tfmoraes";
-    githubId = 351108;
-  };
   tg-x = {
     email = "*@tg-x.net";
     github = "tg-x";
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index f8225cec2b56..9d4d36ac6149 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -191,6 +191,5 @@ stdenv.mkDerivation rec {
     license = with licenses; [ asl20 ];
     platforms = platforms.all;
     broken = stdenv.hostPlatform.isDarwin; # Cannot find macos sdk
-    maintainers = with maintainers; [ tfmoraes ];
   };
 }
diff --git a/pkgs/by-name/wx/wxGTK31/package.nix b/pkgs/by-name/wx/wxGTK31/package.nix
index a37d95ec4caa..e474550d6223 100644
--- a/pkgs/by-name/wx/wxGTK31/package.nix
+++ b/pkgs/by-name/wx/wxGTK31/package.nix
@@ -130,7 +130,6 @@ stdenv.mkDerivation rec {
       lgpl2Plus
       wxWindowsException31
     ];
-    maintainers = with maintainers; [ tfmoraes ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/wx/wxGTK32/package.nix b/pkgs/by-name/wx/wxGTK32/package.nix
index 4161416ce89b..80a179152dfb 100644
--- a/pkgs/by-name/wx/wxGTK32/package.nix
+++ b/pkgs/by-name/wx/wxGTK32/package.nix
@@ -152,7 +152,6 @@ stdenv.mkDerivation rec {
       wxWindowsException31
     ];
     maintainers = with maintainers; [
-      tfmoraes
       fliegendewurst
     ];
     platforms = platforms.unix;
diff --git a/pkgs/by-name/wx/wxwidgets_3_3/package.nix b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
index 05ebb6a946a9..9f16a12edbb5 100644
--- a/pkgs/by-name/wx/wxwidgets_3_3/package.nix
+++ b/pkgs/by-name/wx/wxwidgets_3_3/package.nix
@@ -132,7 +132,6 @@ stdenv.mkDerivation (finalAttrs: {
       wxWindowsException31
     ];
     maintainers = with lib.maintainers; [
-      tfmoraes
       fliegendewurst
       wegank
     ];
diff --git a/pkgs/by-name/ze/zettlr/package.nix b/pkgs/by-name/ze/zettlr/package.nix
index fe3905ec75b3..3c7176f7d144 100644
--- a/pkgs/by-name/ze/zettlr/package.nix
+++ b/pkgs/by-name/ze/zettlr/package.nix
@@ -42,7 +42,6 @@ appimageTools.wrapType2 rec {
     homepage = "https://www.zettlr.com";
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ tfmoraes ];
     mainProgram = "zettlr";
   };
 }
diff --git a/pkgs/development/libraries/gdcm/default.nix b/pkgs/development/libraries/gdcm/default.nix
index 9bbd2f7600c7..3347193c296b 100644
--- a/pkgs/development/libraries/gdcm/default.nix
+++ b/pkgs/development/libraries/gdcm/default.nix
@@ -121,7 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
       bsd3
       asl20
     ];
-    maintainers = with lib.maintainers; [ tfmoraes ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/development/python-modules/pypubsub/default.nix b/pkgs/development/python-modules/pypubsub/default.nix
index 2bf879624a22..895bca300e39 100644
--- a/pkgs/development/python-modules/pypubsub/default.nix
+++ b/pkgs/development/python-modules/pypubsub/default.nix
@@ -40,6 +40,5 @@ buildPythonPackage {
       applications.
     '';
     license = licenses.bsd2;
-    maintainers = with maintainers; [ tfmoraes ];
   };
 }
