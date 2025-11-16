From: "Caleb Norton" <n0603919@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: pin ffmpeg to 7
Date: Sun, 16 Nov 2025 23:45:52 +0000
Message-ID: <462418.patch.841eb40436c3@nixpkgs.nixlore.dev>
In-Reply-To: <462418@nixpkgs.nixlore.dev>
References: <462418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462418/commits/841eb40436c3af0673e7d1d8937ba6853ad70838
X-GitHub-Login: gigamonster256
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index 23edd3c561bd..a72c830c586c 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -10,7 +10,7 @@
   brotli,
   bzip2,
   celt,
-  ffmpeg,
+  ffmpeg_7,
   gmp,
   jack2,
   lame,
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage rec {
 
   patches = [
     (replaceVars ./fix-finding-libs.patch {
-      ffmpeg = lib.getDev ffmpeg;
+      ffmpeg = lib.getDev ffmpeg_7;
       x264 = lib.getDev x264;
     })
   ];
@@ -94,7 +94,7 @@ rustPlatform.buildRustPackage rec {
     brotli
     bzip2
     celt
-    ffmpeg
+    ffmpeg_7
     gmp
     jack2
     lame
