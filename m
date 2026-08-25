From: "Floris van den Bosch" <f.vdbosch98@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ovito: set ffmpeg version to 8
Date: Tue, 25 Aug 2026 17:51:17 +0000
Message-ID: <556470.patch.25fbfc928ff8@nixpkgs.nixlore.dev>
In-Reply-To: <556470@nixpkgs.nixlore.dev>
References: <556470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556470/commits/25fbfc928ff83f2e55fe473f30959ebd2629d48b
X-GitHub-Login: ProodjePindakaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ov/ovito/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ov/ovito/package.nix b/pkgs/by-name/ov/ovito/package.nix
index 465250f171bd..6a1106154d64 100644
--- a/pkgs/by-name/ov/ovito/package.nix
+++ b/pkgs/by-name/ov/ovito/package.nix
@@ -7,7 +7,7 @@
   cmake,
   boost,
   bzip2,
-  ffmpeg,
+  ffmpeg_8,
   fftwSinglePrec,
   hdf5,
   muparser,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     bzip2
-    ffmpeg
+    ffmpeg_8
     fftwSinglePrec
     hdf5
     muparser
