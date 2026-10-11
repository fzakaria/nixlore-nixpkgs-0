From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picard: 3.0.1 -> 3.0.2
Date: Sun, 11 Oct 2026 15:37:14 +0000
Message-ID: <572859.patch.127119550e96@nixpkgs.nixlore.dev>
In-Reply-To: <572859@nixpkgs.nixlore.dev>
References: <572859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572859/commits/127119550e96a6b3cb6c28917e8aff6a52033895
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/metabrainz/picard/releases/tag/release-3.0.2
Diff: https://github.com/metabrainz/picard/compare/release-3.0.1...release-3.0.2
---
 pkgs/by-name/pi/picard/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/picard/package.nix b/pkgs/by-name/pi/picard/package.nix
index adb31b9384ca..d1885ce1fb96 100644
--- a/pkgs/by-name/pi/picard/package.nix
+++ b/pkgs/by-name/pi/picard/package.nix
@@ -17,7 +17,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "picard";
-  version = "3.0.1";
+  version = "3.0.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,7 +25,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "metabrainz";
     repo = "picard";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-CvL/jD+/MiYgSjbQS3nbVkL09TEZCgqGgXdDTRlCsAo=";
+    hash = "sha256-Br7mBWB16jv6p7VoYipCa2TXTQabx9oV8DaS5gxIxzg=";
   };
 
   nativeBuildInputs = [
