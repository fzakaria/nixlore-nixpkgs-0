From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sipsimple: pin ffmpeg to version 7
Date: Mon, 17 Nov 2025 21:11:55 +0000
Message-ID: <462698.patch.0fe6cbdc10e8@nixpkgs.nixlore.dev>
In-Reply-To: <462698@nixpkgs.nixlore.dev>
References: <462698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462698/commits/0fe6cbdc10e8992a21069dfe39a06a0026f74460
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sipsimple/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sipsimple/default.nix b/pkgs/development/python-modules/sipsimple/default.nix
index 3ae4cee38c1a..abd560d70175 100644
--- a/pkgs/development/python-modules/sipsimple/default.nix
+++ b/pkgs/development/python-modules/sipsimple/default.nix
@@ -8,7 +8,7 @@
   cython,
   setuptools,
   alsa-lib,
-  ffmpeg,
+  ffmpeg_7,
   libopus,
   libuuid,
   libv4l,
@@ -102,7 +102,7 @@ buildPythonPackage rec {
 
   buildInputs = [
     alsa-lib
-    ffmpeg
+    ffmpeg_7
     libopus
     libuuid
     libv4l
