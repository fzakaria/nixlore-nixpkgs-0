From: "eyduh" <eyduh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update package.nix
Date: Wed, 09 Dec 2026 10:47:38 +0000
Message-ID: <599781.patch.5c4be15c86e7@nixpkgs.nixlore.dev>
In-Reply-To: <599781@nixpkgs.nixlore.dev>
References: <599781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599781/commits/5c4be15c86e72618d1b99bd788f306934fff0321
X-GitHub-Login: eyduh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hash fix
---
 pkgs/by-name/mi/mixing-station/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 8d8d0ae0c0df..a519b5520550 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
     name = "mixing-station-pc-${finalAttrs.version}.zip";
     extension = "zip";
-    hash = "sha256-HxP6m/nF2Sc0Im3fZutrWwUu36RVFjX7xPps7WT7s2Q=";
+    hash = "sha256-NGoH8c809QkZQ+vSLT+7CCa4YWi1v0OYqMBX7zbse+Q=";
     stripRoot = false;
   };
 
