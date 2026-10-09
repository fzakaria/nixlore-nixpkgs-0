From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] picard: 3.0 -> 3.0.1
Date: Fri, 09 Oct 2026 21:13:17 +0000
Message-ID: <572247.patch.382bf76dfc36@nixpkgs.nixlore.dev>
In-Reply-To: <572247@nixpkgs.nixlore.dev>
References: <572247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572247/commits/382bf76dfc36a3719513b1ed05ea3fd8380eb963
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.1
Diff: https://github.com/metabrainz/picard/compare/release-3.0...release-3.0.1
---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index 9cae641a94a4..adb31b9384ca 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0";
+  version = "3.0.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-aUiXmiGZTg2nQtHlE8B1/DFgvK5jLVOzN8i21fPsNk4=";
+    hash = "sha256-CvL/jD+/MiYgSjbQS3nbVkL09TEZCgqGgXdDTRlCsAo=";
   };
 
   nativeBuildInputs = [
