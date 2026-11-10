From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] sweethome3d-textures-editor: 1.7 -> 2.1
Date: Tue, 10 Nov 2026 21:26:50 +0000
Message-ID: <586416.patch.d7f74e52fc13@nixpkgs.nixlore.dev>
In-Reply-To: <586416@nixpkgs.nixlore.dev>
References: <586416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586416/commits/d7f74e52fc1320fda188f65338560d319bde77e7
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/sweethome3d-textures-editor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
index a2b56af379fd..ec53577a8bb2 100644
--- a/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
+++ b/pkgs/by-name/sw/sweethome3d-textures-editor/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "TexturesLibraryEditor";
-  version = "1.7";
+  version = "2.1";
 
   src = fetchzip {
     url = "mirror://sourceforge/sweethome3d/TexturesLibraryEditor-${finalAttrs.version}-src.zip";
-    hash = "sha256-v8hMEUujTgWvFnBTF8Dnd1iWgoIXBzGMUxBgmjdxx+g=";
+    hash = "sha256-pZTVAS0wo0N9Rlu8ud6B1GXINhBQBYhTdxlodRqvk34=";
   };
 
   strictDeps = true;
