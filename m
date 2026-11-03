From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland-preview-share-picker: 0.2.1 -> 0.3.1
Date: Tue, 03 Nov 2026 11:22:58 +0000
Message-ID: <582643.patch.a4884b6aebf8@nixpkgs.nixlore.dev>
In-Reply-To: <582643@nixpkgs.nixlore.dev>
References: <582643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582643/commits/a4884b6aebf80a577d02983863715f51798d1f3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hy/hyprland-preview-share-picker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
index 2364a19a0d4a..15cf2572a231 100644
--- a/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
+++ b/pkgs/by-name/hy/hyprland-preview-share-picker/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyprland-preview-share-picker";
-  version = "0.2.1";
+  version = "0.3.1";
 
   __structuredAttrs = true;
 
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "hyprland-preview-share-picker";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-Zztb0soSN/NynWnBIGPuUNRKt2xSx/+f+QpYIPRyRdc=";
+    hash = "sha256-0yn7YG18SC6+h3vkJNDUda/esmBl6U1tu1LHIIXSknc=";
   };
 
-  cargoHash = "sha256-AqX9jKj7JLEx1SLefyaWYGbRdk0c3H/NDTIsZy6B6hY=";
+  cargoHash = "sha256-4nd0X6Ii6pbpQgzFCw2yXhl2+C5FyqDsHtbzKNpGW5o=";
 
   nativeBuildInputs = [
     pkg-config
