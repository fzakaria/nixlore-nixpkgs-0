From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tinycdb: change license to MIT
Date: Fri, 07 Aug 2026 09:48:50 +0000
Message-ID: <550132.patch.b2893bced74e@nixpkgs.nixlore.dev>
In-Reply-To: <550132@nixpkgs.nixlore.dev>
References: <550132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550132/commits/b2893bced74eb363f99acd636fa2564cea60ddb1
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://www.corpit.ru/mjt/tinycdb.html (Terms of use section)
---
 pkgs/by-name/ti/tinycdb/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ti/tinycdb/package.nix b/pkgs/by-name/ti/tinycdb/package.nix
index 703fdd45597e..6684e4e24f09 100644
--- a/pkgs/by-name/ti/tinycdb/package.nix
+++ b/pkgs/by-name/ti/tinycdb/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
 
     homepage = "https://www.corpit.ru/mjt/tinycdb.html";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.mit;
     platforms = lib.platforms.linux;
   };
 })
