From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openrct2: 0.5.5 -> 0.5.6
Date: Tue, 13 Oct 2026 06:26:49 +0000
Message-ID: <573505.patch.588e5bc95d07@nixpkgs.nixlore.dev>
In-Reply-To: <573505@nixpkgs.nixlore.dev>
References: <573505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573505/commits/588e5bc95d075869fb6aac1795ce3f10637216f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openrct2/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index a814b0a15a32..8a83ac744b6c 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -44,7 +44,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openrct2";
-  version = "0.5.5";
+  version = "0.5.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -53,21 +53,21 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenRCT2";
     repo = "OpenRCT2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FcZVBhiKLoxVX7rhJEfBqGy+yA8w8twGsVSitVuxbWQ=";
+    hash = "sha256-tEwTrk0iYBco/N4fa7HEwDKRo/WJihQEzVevzul/nKg=";
   };
 
   passthru = {
     updateScript = ./update.sh;
 
-    objects-version = "1.7.11";
+    objects-version = "1.8.0";
     openmusic-version = "1.6.1";
     opensfx-version = "1.0.6";
-    title-sequences-version = "0.4.26";
+    title-sequences-version = "0.5.6";
 
     assets = {
       objects = fetchurl {
         url = "https://github.com/OpenRCT2/objects/releases/download/v${finalAttrs.passthru.objects-version}/objects.zip";
-        hash = "sha256-dOc7vQEjOVEbs1ndD7sUj9qJl5CuN9fWmGHYgYOxlFI=";
+        hash = "sha256-lJvuXKyelBvmO7kjt5JzilB8FVpv6nPtqwsjvt4h0wI=";
       };
       openmusic = fetchurl {
         url = "https://github.com/OpenRCT2/OpenMusic/releases/download/v${finalAttrs.passthru.openmusic-version}/openmusic.zip";
@@ -79,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       };
       title-sequences = fetchurl {
         url = "https://github.com/OpenRCT2/title-sequences/releases/download/v${finalAttrs.passthru.title-sequences-version}/title-sequences.zip";
-        hash = "sha256-2ruXh7FXY0L8pN2fZLP4z6BKfmzpwruWEPR7dikFyFg=";
+        hash = "sha256-N6womFuvGDuuJ69ycQYTWV9oPcJIksBZiftr/QFr210=";
       };
     };
   };
