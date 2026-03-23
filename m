From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] jsdoc: remove me from maintainers
Date: Mon, 23 Mar 2026 23:44:58 +0000
Message-ID: <502861.patch.d39b778a24c3@nixpkgs.nixlore.dev>
In-Reply-To: <502861@nixpkgs.nixlore.dev>
References: <502861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502861/commits/d39b778a24c3d3ddb155897eb522d3eff52821ac
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jsdoc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/js/jsdoc/package.nix b/pkgs/by-name/js/jsdoc/package.nix
index 5a34b37f4b80..929b76f3657a 100644
--- a/pkgs/by-name/js/jsdoc/package.nix
+++ b/pkgs/by-name/js/jsdoc/package.nix
@@ -45,6 +45,6 @@ buildNpmPackage (finalAttrs: {
     description = "API documentation generator for JavaScript";
     homepage = "https://jsdoc.app";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ pyrox0 ];
+    maintainers = [ ];
   };
 })
