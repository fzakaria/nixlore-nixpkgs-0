From: "Gliczy" <129636582+Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] punes: pin ffmpeg_8
Date: Thu, 13 Aug 2026 12:36:38 +0000
Message-ID: <552278.patch.f4be6e7b5b67@nixpkgs.nixlore.dev>
In-Reply-To: <552278@nixpkgs.nixlore.dev>
References: <552278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552278/commits/f4be6e7b5b679a09a8d19944a2cea5b5db0cef60
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pu/punes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pu/punes/package.nix b/pkgs/by-name/pu/punes/package.nix
index decc5d20c9d8..e599edc5ffab 100644
--- a/pkgs/by-name/pu/punes/package.nix
+++ b/pkgs/by-name/pu/punes/package.nix
@@ -6,7 +6,7 @@
   gitUpdater,
   cmake,
   pkg-config,
-  ffmpeg,
+  ffmpeg_8,
   libGLU,
   alsa-lib,
   libx11,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]);
 
   buildInputs = [
-    ffmpeg
+    ffmpeg_8
     libGLU
   ]
   ++ (with qtPackages; [
