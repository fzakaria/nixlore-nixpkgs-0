From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypaperless: 5.1.0 -> 5.2.0
Date: Tue, 18 Nov 2025 18:56:57 +0000
Message-ID: <462965.patch.086673c171c1@nixpkgs.nixlore.dev>
In-Reply-To: <462965@nixpkgs.nixlore.dev>
References: <462965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462965/commits/086673c171c1d5b4f5cef6632daeca9caea7daa9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tb1337/paperless-api/compare/v5.1.0...v5.2.0

Changelog: https://github.com/tb1337/paperless-api/releases/tag/v5.2.0
---
 pkgs/development/python-modules/pypaperless/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypaperless/default.nix b/pkgs/development/python-modules/pypaperless/default.nix
index b6ce03d6b228..fdb385358e93 100644
--- a/pkgs/development/python-modules/pypaperless/default.nix
+++ b/pkgs/development/python-modules/pypaperless/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pypaperless";
-  version = "5.1.0";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tb1337";
     repo = "paperless-api";
     tag = "v${version}";
-    hash = "sha256-J2YAUVgiXcb9jM0yDkBkg3X7k8B7hT3dxeEI5Tn2QLY=";
+    hash = "sha256-QZQtANLiOs7Yl/8AAD65LFG5x8CIZHCgSusR55KmgFk=";
   };
 
   postPatch = ''
