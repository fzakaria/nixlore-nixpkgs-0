From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vivictpp: fix build by pinning ffmpeg_8
Date: Sun, 08 Nov 2026 21:02:02 +0000
Message-ID: <585105.patch.4e94d16a5fba@nixpkgs.nixlore.dev>
In-Reply-To: <585105@nixpkgs.nixlore.dev>
References: <585105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585105/commits/4e94d16a5fba5c7ce799c0e0d6c83721f8421b73
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vivictpp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vivictpp/package.nix b/pkgs/by-name/vi/vivictpp/package.nix
index 8a77dc8faf11..2a99f95d2971 100644
--- a/pkgs/by-name/vi/vivictpp/package.nix
+++ b/pkgs/by-name/vi/vivictpp/package.nix
@@ -13,7 +13,7 @@
   libx11,
   freetype,
   harfbuzz,
-  ffmpeg,
+  ffmpeg_8,
   cacert,
   zlib,
   writeShellScript,
@@ -74,7 +74,7 @@ stdenv.mkDerivation {
     SDL2_ttf
     freetype
     harfbuzz
-    ffmpeg
+    ffmpeg_8 # https://github.com/vivictorg/vivictpp/issues/86
     zlib
   ];
 
