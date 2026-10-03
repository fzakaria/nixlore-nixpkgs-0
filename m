From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xnviewmp: 1.11.7 -> 1.12.1
Date: Sat, 03 Oct 2026 16:23:55 +0000
Message-ID: <569887.patch.e4140186049f@nixpkgs.nixlore.dev>
In-Reply-To: <569887@nixpkgs.nixlore.dev>
References: <569887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569887/commits/e4140186049f259c62fcb0a1715f6336ea96321a
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://newsgroup.xnview.com/viewtopic.php?t=51396
---
 pkgs/by-name/xn/xnviewmp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xn/xnviewmp/package.nix b/pkgs/by-name/xn/xnviewmp/package.nix
index dbdd4115fca1..436271c8fc6a 100644
--- a/pkgs/by-name/xn/xnviewmp/package.nix
+++ b/pkgs/by-name/xn/xnviewmp/package.nix
@@ -25,11 +25,11 @@ let
 in
 appimageTools.wrapType2 rec {
   pname = "xnviewmp";
-  version = "1.11.7";
+  version = "1.12.1";
 
   src = fetchurl {
     url = "https://download.xnview.com/old_versions/XnView_MP/XnView_MP-${version}.glibc2.34-x86_64.AppImage";
-    hash = "sha256-evKMV4K0tBW8mrE3TFBpkj5lao6y/i9cWF2uPV4zeBw=";
+    hash = "sha256-3iAi6/+GEaFiobk1n1aciHidOmdyDkmGKAgXvbqddQc=";
   };
 
   nativeBuildInputs = [
@@ -48,7 +48,7 @@ appimageTools.wrapType2 rec {
   ];
 
   extraPkgs = pkgs: [
-    pkgs.qt5.qtbase
+    pkgs.qt6.qtbase
   ];
 
   extraInstallCommands = ''
