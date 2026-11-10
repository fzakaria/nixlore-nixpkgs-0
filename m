From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] sweethome3d-furniture-editor: 1.28 -> 2.2
Date: Tue, 10 Nov 2026 21:26:49 +0000
Message-ID: <586416.patch.3c3293838979@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/3c32938389796fe6d36f9accc2e8627875af88d7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
index a4a9ac58b773..2b8480ff9b01 100644
--- a/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
+++ b/pkgs/by-name/sw/sweethome3d-furniture-editor/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "FurnitureLibraryEditor";
-  version = "1.28";
+  version = "2.2";
 
   src = fetchzip {
     url = "mirror://sourceforge/sweethome3d/FurnitureLibraryEditor-${finalAttrs.version}-src.zip";
-    hash = "sha256-pqsSxQPzsyx4PS98fgU6UFhPWhpQoepGm0uJtkvV46c=";
+    hash = "sha256-KIPtdWaV9EB03WIkQvp08oMLiRz7fJ5XRHkhG/MiQlE=";
   };
 
   strictDeps = true;
