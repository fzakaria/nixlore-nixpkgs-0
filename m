From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop urlordjames
Date: Tue, 24 Feb 2026 17:38:20 +0000
Message-ID: <493726.patch.1894b35fe06c@nixpkgs.nixlore.dev>
In-Reply-To: <493726@nixpkgs.nixlore.dev>
References: <493726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493726/commits/1894b35fe06c83578830d1bfd54e86f934124110
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                      | 6 ------
 pkgs/by-name/dn/dnd-tools/package.nix                | 2 +-
 pkgs/by-name/dr/drogon/package.nix                   | 2 +-
 pkgs/by-name/mn/mnamer/package.nix                   | 2 +-
 pkgs/development/python-modules/leb128/default.nix   | 2 +-
 pkgs/development/python-modules/teletype/default.nix | 2 +-
 6 files changed, 5 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1d0d9e792952..8506c083d142 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -27789,12 +27789,6 @@
     githubId = 771193;
     name = "Matej Urbas";
   };
-  urlordjames = {
-    email = "urlordjames@gmail.com";
-    github = "urlordjames";
-    githubId = 32751441;
-    name = "urlordjames";
-  };
   ursi = {
     email = "masondeanm@aol.com";
     github = "ursi";
diff --git a/pkgs/by-name/dn/dnd-tools/package.nix b/pkgs/by-name/dn/dnd-tools/package.nix
index 05d69cc16ff0..e5e6be9eb398 100644
--- a/pkgs/by-name/dn/dnd-tools/package.nix
+++ b/pkgs/by-name/dn/dnd-tools/package.nix
@@ -34,6 +34,6 @@ python3.pkgs.buildPythonApplication {
     description = "Set of interactive command line tools for Dungeons and Dragons 5th Edition";
     mainProgram = "dnd-tools";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.urlordjames ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dr/drogon/package.nix b/pkgs/by-name/dr/drogon/package.nix
index 46bc224617e7..9790bf30e6d7 100644
--- a/pkgs/by-name/dr/drogon/package.nix
+++ b/pkgs/by-name/dr/drogon/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/drogonframework/drogon";
     description = "C++14/17 based HTTP web application framework";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urlordjames ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/mn/mnamer/package.nix b/pkgs/by-name/mn/mnamer/package.nix
index b777968b6a93..d80ae16df58e 100644
--- a/pkgs/by-name/mn/mnamer/package.nix
+++ b/pkgs/by-name/mn/mnamer/package.nix
@@ -51,6 +51,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     description = "Intelligent and highly configurable media organization utility";
     mainProgram = "mnamer";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urlordjames ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/python-modules/leb128/default.nix b/pkgs/development/python-modules/leb128/default.nix
index a19f9b92ed0c..42ef624c8e68 100644
--- a/pkgs/development/python-modules/leb128/default.nix
+++ b/pkgs/development/python-modules/leb128/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     description = "Utility to encode and decode Little Endian Base 128";
     homepage = "https://github.com/mohanson/leb128";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urlordjames ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/teletype/default.nix b/pkgs/development/python-modules/teletype/default.nix
index a5315b032689..51d008c0bab1 100644
--- a/pkgs/development/python-modules/teletype/default.nix
+++ b/pkgs/development/python-modules/teletype/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage rec {
     description = "High-level cross platform tty library";
     homepage = "https://github.com/jkwill87/teletype";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ urlordjames ];
+    maintainers = [ ];
   };
 }
