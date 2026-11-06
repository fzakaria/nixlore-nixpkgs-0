From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.gst-python: 1.28.6 -> 1.28.9
Date: Fri, 06 Nov 2026 19:09:10 +0000
Message-ID: <584129.patch.51c2415a5139@nixpkgs.nixlore.dev>
In-Reply-To: <584129@nixpkgs.nixlore.dev>
References: <584129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584129/commits/51c2415a51393d7982aa5b9af734e2483d28371f
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gst-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index af6a9347b0e3..aeaa5f7eaf9e 100644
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
