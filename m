From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shacl2code: 1.2.0 -> 1.3.2
Date: Fri, 04 Sep 2026 00:10:39 +0000
Message-ID: <559707.patch.2c9485e683be@nixpkgs.nixlore.dev>
In-Reply-To: <559707@nixpkgs.nixlore.dev>
References: <559707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559707/commits/2c9485e683beacd5e4256ff473de7468439e8e10
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JPEWdev/shacl2code/compare/v1.2.0...v1.3.2

Changelog: https://github.com/JPEWdev/shacl2code/releases/tag/v1.3.2
---
 pkgs/development/python-modules/shacl2code/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/shacl2code/default.nix b/pkgs/development/python-modules/shacl2code/default.nix
index 748be754897e..fcf68d7533ba 100644
--- a/pkgs/development/python-modules/shacl2code/default.nix
+++ b/pkgs/development/python-modules/shacl2code/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "shacl2code";
-  version = "1.2.0";
+  version = "1.3.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "JPEWdev";
     repo = "shacl2code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YGZLvJRoA0sMjTvYYChZMWtERjXLWgHe1WgzNEG9xGc=";
+    hash = "sha256-N6coxDngvaDOSZaETT7amjJQtQeorMVfa1qTM45H3gY=";
   };
 
   build-system = [ hatchling ];
