From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.peakrdl-cheader: 1.0.0 -> 1.1.0
Date: Tue, 07 Apr 2026 05:08:58 +0000
Message-ID: <507485.patch.e3b21a7341d6@nixpkgs.nixlore.dev>
In-Reply-To: <507485@nixpkgs.nixlore.dev>
References: <507485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507485/commits/e3b21a7341d6491b98319a3798ca99d61f07f55c
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a change in license to lgpl3Only.
---
 pkgs/development/python-modules/peakrdl-cheader/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/peakrdl-cheader/default.nix b/pkgs/development/python-modules/peakrdl-cheader/default.nix
index 3e9664896639..1bef65a58fee 100644
--- a/pkgs/development/python-modules/peakrdl-cheader/default.nix
+++ b/pkgs/development/python-modules/peakrdl-cheader/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "peakrdl-cheader";
-  version = "1.0.0";
+  version = "1.1.0";
 
   pyproject = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SystemRDL";
     repo = "PeakRDL-cheader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1LxKGCea5ClKmrArl+CM6ZRpiTh2ThbYSe9TYYHjRlY=";
+    hash = "sha256-IPGNauPA9y1HNEbk3eEOog17++/gSJt+185i+DFb54U=";
   };
 
   build-system = [
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "C Header generator for a SystemRDL definition";
     homepage = "https://peakrdl-cheader.readthedocs.io/";
-    license = lib.licenses.lgpl3;
+    license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.jmbaur ];
   };
 })
