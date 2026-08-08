From: "Sashanoraa" <sasha@noraa.gay>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kitty-img: 1.1.0 -> 1.1.1
Date: Sat, 08 Aug 2026 19:14:25 +0000
Message-ID: <550566.patch.ce161a68bf9d@nixpkgs.nixlore.dev>
In-Reply-To: <550566@nixpkgs.nixlore.dev>
References: <550566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550566/commits/ce161a68bf9dcd919e1e8f13bdfc83f31c7027b7
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b05e9b0ab1d2f439a6e0275496c2afa8815f26c2)
---
 pkgs/by-name/ki/kitty-img/package.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ki/kitty-img/package.nix b/pkgs/by-name/ki/kitty-img/package.nix
index 96a6da300e1e..86a3550be4e2 100644
--- a/pkgs/by-name/ki/kitty-img/package.nix
+++ b/pkgs/by-name/ki/kitty-img/package.nix
@@ -1,26 +1,26 @@
 {
   lib,
   rustPlatform,
-  fetchFromSourcehut,
+  fetchFromCodeberg,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kitty-img";
-  version = "1.1.0";
+  version = "1.1.1";
 
-  src = fetchFromSourcehut {
-    owner = "~zethra";
+  src = fetchFromCodeberg {
+    owner = "sashanoraa";
     repo = "kitty-img";
     rev = finalAttrs.version;
-    hash = "sha256-liqLocNIIOmkVWI8H9WU7T352sK7sceVtOX+R0BQ/uk=";
+    hash = "sha256-r5gt5ESQ/2Z//k6rZtPSp1dnQOYvB6+7T7LUcSryrHY=";
   };
 
-  cargoHash = "sha256-50M1TUGvjELARt/gvtyAPNL0hG1ekKwdefI9nMEsTo0=";
+  cargoHash = "sha256-S/f2Q9SpPuAJLr8QkdWjRGwcuE64AhXJMcXMvwAMIUw=";
 
   meta = {
     description = "Print images inline in kitty";
-    homepage = "https://git.sr.ht/~zethra/kitty-img";
-    changelog = "https://git.sr.ht/~zethra/kitty-img/refs/${finalAttrs.version}";
+    homepage = "https://codeberg.org/sashanoraa/kitty-img";
+    changelog = "https://codeberg.org/sashanoraa/kitty-img/releases/tag/${finalAttrs.version}";
     license = with lib.licenses; [ mit ];
     maintainers = with lib.maintainers; [ gaykitty ];
     mainProgram = "kitty-img";
