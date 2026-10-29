From: "whoomee" <git@miglix.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gst-python: 1.28.6 -> 1.28.8
Date: Thu, 29 Oct 2026 16:23:48 +0000
Message-ID: <580577.patch.57082d10bb15@nixpkgs.nixlore.dev>
In-Reply-To: <580577@nixpkgs.nixlore.dev>
References: <580577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580577/commits/57082d10bb151e19cae463d008099eefc5d6e381
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gst-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gst-python/default.nix b/pkgs/development/python-modules/gst-python/default.nix
index af6a9347b0e3..7b3d47f0c647 100644
--- a/pkgs/development/python-modules/gst-python/default.nix
+++ b/pkgs/development/python-modules/gst-python/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "gst-python";
-  version = "1.28.6";
+  version = "1.28.8";
 
   pyproject = false;
 
@@ -32,7 +32,7 @@ buildPythonPackage rec {
 
   src = fetchurl {
     url = "https://gstreamer.freedesktop.org/src/gst-python/gst-python-${version}.tar.xz";
-    hash = "sha256-NNWEQMU7VJWhI9Ckt7ervG6XkqWyGVTbhqB5Gxb24BI=";
+    hash = "sha256-bg2N2SAjS5/uuGAD2PQ8GZZJH52BkIgjKb9W9gpwIG4=";
   };
 
   patches = [
