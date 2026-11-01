From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: 3.0.3 -> 3.0.4
Date: Sun, 01 Nov 2026 16:22:16 +0000
Message-ID: <581820.patch.8b1e681d6002@nixpkgs.nixlore.dev>
In-Reply-To: <581820@nixpkgs.nixlore.dev>
References: <581820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581820/commits/8b1e681d6002662100bfcdf6bae6f9ff7f285a18
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.4
Diff: https://github.com/metabrainz/picard/compare/release-3.0.3...release-3.0.4
---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index c4d101332538..c2ca1fd1a402 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0.3";
+  version = "3.0.4";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-4WNkUQ/lz5iYGIW3i57vZm2/111lExtUeo4SIxSwHqs=";
+    hash = "sha256-4i7JjUfO7eyVwrRHs3SMKwl66LjGzVWYQEAPnFNoMJ8=";
   };
 
   nativeBuildInputs = [
