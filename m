From: "Aaron VonderHaar" <gruen0aermel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fceux: pin to ffmpeg 8 to fix build failure
Date: Thu, 27 Aug 2026 09:05:35 +0000
Message-ID: <556977.patch.903b0279148b@nixpkgs.nixlore.dev>
In-Reply-To: <556977@nixpkgs.nixlore.dev>
References: <556977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556977/commits/903b0279148bfada45cbf62a5cf2767eb1fee644
X-GitHub-Login: avh4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fceux/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 659c2398c982..2b124430ebdb 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -4,7 +4,7 @@
   SDL2,
   cmake,
   fetchFromGitHub,
-  ffmpeg,
+  ffmpeg_8,
   libx11,
   libxdmcp,
   libxcb,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    ffmpeg
+    ffmpeg_8
     libx11
     libxdmcp
     libxcb
