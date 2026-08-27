From: "vodkya" <vodkya@vodkya.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tetrio-plus: update tpsecore wasm filename
Date: Thu, 27 Aug 2026 21:57:06 +0000
Message-ID: <557179.patch.ebbaf3eb4f30@nixpkgs.nixlore.dev>
In-Reply-To: <557179@nixpkgs.nixlore.dev>
References: <557179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557179/commits/ebbaf3eb4f3068050de3e5d62ddd44bc5afcb79c
X-GitHub-Login: vodkya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-plus/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/tetrio-plus/package.nix b/pkgs/by-name/te/tetrio-plus/package.nix
index 29a5f83eb8b4..ef3043271335 100644
--- a/pkgs/by-name/te/tetrio-plus/package.nix
+++ b/pkgs/by-name/te/tetrio-plus/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp -r $src out/tetrioplus
     chmod -R u+w out/tetrioplus
     # Install tpsecore
-    cp ${tpsecore}/{tpsecore_bg.wasm,tpsecore.js} out/tetrioplus/source/lib/
+    cp ${tpsecore}/{tpsecore.wasm,tpsecore.js} out/tetrioplus/source/lib/
 
     # Disable useless uninstall button in the tetrio-plus popup
     substituteInPlace out/tetrioplus/desktop-manifest.js \
