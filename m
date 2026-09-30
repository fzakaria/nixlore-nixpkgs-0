From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.av: 17.0.1 -> 18.1.0
Date: Wed, 30 Sep 2026 15:22:30 +0000
Message-ID: <568702.patch.c174df529a27@nixpkgs.nixlore.dev>
In-Reply-To: <568702@nixpkgs.nixlore.dev>
References: <568702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568702/commits/c174df529a27bb3a799c6dfbaae13871e0a2fa1e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PyAV-Org/PyAV/compare/v17.0.1...v18.1.0

Changelog: https://github.com/PyAV-Org/PyAV/blob/v18.1.0/CHANGELOG.rst
---
 pkgs/development/python-modules/av/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/av/default.nix b/pkgs/development/python-modules/av/default.nix
index 006cd2ee46d0..9942a139b60d 100644
--- a/pkgs/development/python-modules/av/default.nix
+++ b/pkgs/development/python-modules/av/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "av";
-  version = "17.0.1";
+  version = "18.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "PyAV-Org";
     repo = "PyAV";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IS+qSwvpNbhOazkgZh9hzzaTLxSgU7uZjGmaOIkhskc=";
+    hash = "sha256-RZdGDTIIPNptT8KKU1o4WXZfbGTPM6MpQ5wuvZzm+O4=";
   };
 
   build-system = [
@@ -78,14 +78,12 @@ buildPythonPackage (finalAttrs: {
     "av.container"
     "av._core"
     "av.datasets"
-    "av.descriptor"
     "av.dictionary"
     "av.error"
     "av.filter"
     "av.format"
     "av.frame"
     "av.logging"
-    "av.option"
     "av.packet"
     "av.plane"
     "av.stream"
