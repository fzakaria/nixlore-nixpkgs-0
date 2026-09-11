From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tetex: add license
Date: Fri, 11 Sep 2026 00:51:56 +0000
Message-ID: <562051.patch.4b87f6a6de32@nixpkgs.nixlore.dev>
In-Reply-To: <562051@nixpkgs.nixlore.dev>
References: <562051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562051/commits/4b87f6a6de32ad2104851b672353cc7295e207e1
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetex/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/te/tetex/package.nix b/pkgs/by-name/te/tetex/package.nix
index f42138f5fdfa..c90b15260d68 100644
--- a/pkgs/by-name/te/tetex/package.nix
+++ b/pkgs/by-name/te/tetex/package.nix
@@ -91,5 +91,11 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.unix;
     hydraPlatforms = [ ];
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Plus # Bundles some GPL2+ dependencies
+        free # Package itself is miscellaneously free
+      ];
   };
 })
