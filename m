From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] python3Packages.gst-python: 1.28.6 -> 1.28.9
Date: Sun, 15 Nov 2026 18:10:43 +0000
Message-ID: <588689.patch.69cbb2475d3c@nixpkgs.nixlore.dev>
In-Reply-To: <588689@nixpkgs.nixlore.dev>
References: <588689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588689/commits/69cbb2475d3c811f6d220bfe865242a4eb86c9fd
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51c2415a51393d7982aa5b9af734e2483d28371f)
---
 pkgs/development/python-modules/gst-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index 0056eb03a01c..578e2ead6587 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "gst-python";
-  version = "1.28.6";
+  version = "1.28.9";
 
   pyproject = false;
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/gst-python/gst-python-${version}.tar.xz";
-    hash = "sha256-NNWEQMU7VJWhI9Ckt7ervG6XkqWyGVTbhqB5Gxb24BI=";
+    hash = "sha256-5q0mWPrVuW2Zr3LO7H5ImV/3kvvaQ400SG0YnOBHcYo=";
   };
 
   patches = [
