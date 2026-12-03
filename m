From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.epaper-dithering: 6.1.1 -> 7.1.0
Date: Thu, 03 Dec 2026 01:25:19 +0000
Message-ID: <596878.patch.27e4489170cb@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/27e4489170cb5064a89bd2e0b3851691c014d33e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/OpenDisplay/epaper-dithering/compare/epaper-dithering-v6.1.1...epaper-dithering-v7.1.0

Changelog: https://github.com/OpenDisplay/epaper-dithering/releases/tag/epaper-dithering-v7.1.0
---
 .../development/python-modules/epaper-dithering/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/epaper-dithering/default.nix b/pkgs/development/python-modules/epaper-dithering/default.nix
index abf3209b79c8..a7d228a778d7 100644
--- a/pkgs/development/python-modules/epaper-dithering/default.nix
+++ b/pkgs/development/python-modules/epaper-dithering/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "epaper-dithering";
-  version = "6.1.1";
+  version = "7.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "OpenDisplay";
     repo = "epaper-dithering";
     tag = "epaper-dithering-v${finalAttrs.version}";
-    hash = "sha256-rKf8sM9F0qk2sw7HHyUo0A68ttIBlXeXNThts4BFSRo=";
+    hash = "sha256-rjrwTHST7tNHjED3QDSWwMKJ+RKBse30cMkXPclbTSA=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/python";
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
       src
       sourceRoot
       ;
-    hash = "sha256-KjG9DDx3zngJKkTvfGfeAdSQ6unEBfvy3xdc/Xg2mFs=";
+    hash = "sha256-OOAs29RbCTCP4SD3SH6ymy6XtnyCZxLQVEU3vTunS04=";
   };
 
   nativeBuildInputs = [
