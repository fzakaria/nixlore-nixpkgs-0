From: "Lin Xianyi" <iynaix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swayimg: 5.5 -> 5.6
Date: Tue, 08 Sep 2026 04:33:55 +0000
Message-ID: <561142.patch.6f7a42550ab8@nixpkgs.nixlore.dev>
In-Reply-To: <561142@nixpkgs.nixlore.dev>
References: <561142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561142/commits/6f7a42550ab818811302a4ce21efb94c06543239
X-GitHub-Login: iynaix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/artemsen/swayimg/releases/tag/v5.6
---
 pkgs/by-name/sw/swayimg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swayimg/package.nix b/pkgs/by-name/sw/swayimg/package.nix
index e260e2cddbfe..f43f83b9d08c 100644
--- a/pkgs/by-name/sw/swayimg/package.nix
+++ b/pkgs/by-name/sw/swayimg/package.nix
@@ -13,6 +13,7 @@
   exiv2,
   fontconfig,
   giflib,
+  ffmpeg,
   libheif,
   libjpeg,
   libwebp,
@@ -34,13 +35,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swayimg";
-  version = "5.5";
+  version = "5.6";
 
   src = fetchFromGitHub {
     owner = "artemsen";
     repo = "swayimg";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PaxVcuEafLdUETSG78lGSaDukPv/2m1TUbfvpBZTT40=";
+    hash = "sha256-R+tdrKnQXLMu+nrcZRiH9SoiMYoV2LTFHS+jYXLJb7g=";
   };
 
   strictDeps = true;
@@ -69,6 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     exiv2
     fontconfig
     giflib
+    ffmpeg
     libheif
     libjpeg
     libwebp
