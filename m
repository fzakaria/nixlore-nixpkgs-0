From: "Canaan Epperson" <c_eps@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: 1.1.0 -> 1.1.1
Date: Sat, 18 Apr 2026 00:54:15 +0000
Message-ID: <511053.patch.8f0aad115d40@nixpkgs.nixlore.dev>
In-Reply-To: <511053@nixpkgs.nixlore.dev>
References: <511053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511053/commits/8f0aad115d40194fc40bf7fa00817399a651e6db
X-GitHub-Login: Disciple153
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/FreeCAD/FreeCAD/releases/tag/1.1.1
---
 pkgs/by-name/fr/freecad/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 6c7d484c1940..5e04316c6f8d 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -55,13 +55,13 @@ in
 freecad-utils.makeCustomizable (
   stdenv.mkDerivation (finalAttrs: {
     pname = "freecad";
-    version = "1.1.0";
+    version = "1.1.1";
 
     src = fetchFromGitHub {
       owner = "FreeCAD";
       repo = "FreeCAD";
       tag = finalAttrs.version;
-      hash = "sha256-knyc4Ts9dd12i0SsVDeoCs37jrMxekc07KBf3wJvNgk=";
+      hash = "sha256-7/VEbs8YDM1Xwc819ab6av5fgRSIbbB6LeCM0V08vRU=";
       fetchSubmodules = true;
     };
 
