From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fooyin: 0.11.1 -> 0.12.6
Date: Thu, 06 Aug 2026 16:23:27 +0000
Message-ID: <549927.patch.ef0ae638ce0c@nixpkgs.nixlore.dev>
In-Reply-To: <549927@nixpkgs.nixlore.dev>
References: <549927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549927/commits/ef0ae638ce0c0f2f5e0144f3150feb37bf282715
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 32fae334adf9..784981c408ea 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -16,6 +16,8 @@
   libopenmpt,
   soundtouch,
   soxr,
+  libpulseaudio,
+  libprojectm,
   game-music-emu,
   SDL2,
   icu,
@@ -26,7 +28,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.11.1";
+  version = "0.12.6";
 
   __structuredAttrs = true;
 
@@ -34,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-228hxjKkxE0ILzP8dnIS21R3AW9Y0+wutgcYlQdCgXc=";
+    hash = "sha256-rmejU5Q/qpxvIpl9HpXa0qdr/yQk6eKhbhEvNnvAYgw=";
   };
 
   buildInputs = [
@@ -59,6 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
     game-music-emu
     soundtouch
     soxr
+    libpulseaudio
+    libprojectm
   ];
 
   nativeBuildInputs = [
