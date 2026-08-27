From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gogdl: 1.2.2 -> 1.3.0
Date: Thu, 27 Aug 2026 12:07:39 +0000
Message-ID: <557030.patch.bfa746ba377c@nixpkgs.nixlore.dev>
In-Reply-To: <557030@nixpkgs.nixlore.dev>
References: <557030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557030/commits/bfa746ba377ca2135308b82dd19894b215300290
X-GitHub-Login: Golbinex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/releases/tag/v1.3.0
Diff:
https://github.com/Heroic-Games-Launcher/heroic-gogdl/compare/v1.2.2...v1.3.0

Co-authored-by: Keenan Weaver <keenanweaver@protonmail.com>
(cherry picked from commit b5fa4928ecbdcdd2d5f71f5654ddfcb7848ce72b)
---
 pkgs/by-name/go/gogdl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
index 3c5df2a78ba0..7dbc0feb7370 100644
--- a/pkgs/by-name/go/gogdl/package.nix
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "gogdl";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     repo = "heroic-gogdl";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-gXAlZa4rml8fH54jpOIXZN0/1iieLpZwpii5ICHQ2Sc=";
+    hash = "sha256-tTd41ufxPObXwLpA1F0HXNEROnJwHt4WpojsRnNLml0=";
   };
 
   build-system = with python3Packages; [
