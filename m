From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypaperless: 5.0.0 -> 5.1.0
Date: Mon, 20 Oct 2025 04:33:11 +0000
Message-ID: <453711.patch.7266d38b09bd@nixpkgs.nixlore.dev>
In-Reply-To: <453711@nixpkgs.nixlore.dev>
References: <453711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453711/commits/7266d38b09bd59f7c4d6eb4c970a7436d71c2103
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tb1337/paperless-api/compare/v5.0.0...v5.1.0

Changelog: https://github.com/tb1337/paperless-api/releases/tag/v5.1.0
---
 pkgs/development/python-modules/pypaperless/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index ffbc40c6d872..b6ce03d6b228 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pypaperless";
-  version = "5.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tb1337";
     repo = "paperless-api";
     tag = "v${version}";
-    hash = "sha256-ItaHtAhLrrrLrem6gW5oRUqYIJAdhBJH+aig2cWN1a4=";
+    hash = "sha256-J2YAUVgiXcb9jM0yDkBkg3X7k8B7hT3dxeEI5Tn2QLY=";
   };
 
   postPatch = ''
@@ -30,11 +30,6 @@ buildPythonPackage rec {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "aiohttp"
-    "yarl"
-  ];
-
   dependencies = [
     aiohttp
     yarl
