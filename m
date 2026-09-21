From: "alden" <84120+alden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fooyin: 0.12.6 -> 0.13.1
Date: Mon, 21 Sep 2026 23:27:06 +0000
Message-ID: <565675.patch.96912551fa1e@nixpkgs.nixlore.dev>
In-Reply-To: <565675@nixpkgs.nixlore.dev>
References: <565675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565675/commits/96912551fa1e4aa74b585adba46b0c6576c4db66
X-GitHub-Login: alden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fooyin/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fooyin/package.nix b/pkgs/by-name/fo/fooyin/package.nix
index 784981c408ea..f89d5b71a8a5 100644
--- a/pkgs/by-name/fo/fooyin/package.nix
+++ b/pkgs/by-name/fo/fooyin/package.nix
@@ -18,6 +18,8 @@
   soxr,
   libpulseaudio,
   libprojectm,
+  libcdio,
+  libcdio-paranoia,
   game-music-emu,
   SDL2,
   icu,
@@ -28,7 +30,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fooyin";
-  version = "0.12.6";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -36,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fooyin";
     repo = "fooyin";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rmejU5Q/qpxvIpl9HpXa0qdr/yQk6eKhbhEvNnvAYgw=";
+    hash = "sha256-HinvM2lB8CQhYNJjXt5ZVR2cw2hfVpKbtKG0BzmirCs=";
   };
 
   buildInputs = [
@@ -63,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     soxr
     libpulseaudio
     libprojectm
+    libcdio
+    libcdio-paranoia
   ];
 
   nativeBuildInputs = [
@@ -89,7 +93,11 @@ stdenv.mkDerivation (finalAttrs: {
     downloadPage = "https://github.com/fooyin/fooyin";
     mainProgram = "fooyin";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ peterhoeg ];
+    maintainers = with lib.maintainers; [
+      peterhoeg
+      alden
+      keenanweaver
+    ];
     platforms = lib.platforms.linux;
   };
 })
