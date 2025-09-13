From: "Dan Audne" <dan@audne.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alvr: add missing gmp dependency
Date: Sat, 13 Sep 2025 16:58:17 +0000
Message-ID: <442671.patch.6a3e92cea7fa@nixpkgs.nixlore.dev>
In-Reply-To: <442671@nixpkgs.nixlore.dev>
References: <442671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442671/commits/6a3e92cea7faa8bea45e9dd5a2ca200f94c46eb4
X-GitHub-Login: ProfChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alvr/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index b8eb338cca50..c4a462ba49ea 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -11,6 +11,7 @@
   bzip2,
   celt,
   ffmpeg,
+  gmp,
   jack2,
   lame,
   libX11,
@@ -37,7 +38,6 @@
   x264,
   xvidcore,
 }:
-
 rustPlatform.buildRustPackage rec {
   pname = "alvr";
   version = "20.14.1";
@@ -90,6 +90,7 @@ rustPlatform.buildRustPackage rec {
     bzip2
     celt
     ffmpeg
+    gmp
     jack2
     lame
     libX11
