From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: 3.0.2 -> 3.0.3
Date: Thu, 29 Oct 2026 22:30:24 +0000
Message-ID: <580708.patch.eac81710cd6f@nixpkgs.nixlore.dev>
In-Reply-To: <580708@nixpkgs.nixlore.dev>
References: <580708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580708/commits/eac81710cd6ff807a86073dab70f48ce1c1f4a2d
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.3
Diff: https://github.com/metabrainz/picard/compare/release-3.0.2...release-3.0.3
---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index d1885ce1fb96..c4d101332538 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0.2";
+  version = "3.0.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-Br7mBWB16jv6p7VoYipCa2TXTQabx9oV8DaS5gxIxzg=";
+    hash = "sha256-4WNkUQ/lz5iYGIW3i57vZm2/111lExtUeo4SIxSwHqs=";
   };
 
   nativeBuildInputs = [
