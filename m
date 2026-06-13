From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gfan: fix licensing
Date: Sat, 13 Jun 2026 18:40:23 +0000
Message-ID: <531438.patch.b964c6066a91@nixpkgs.nixlore.dev>
In-Reply-To: <531438@nixpkgs.nixlore.dev>
References: <531438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531438/commits/b964c6066a911f5df52a3681f9da1f3b426c4272
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gfan/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gf/gfan/package.nix b/pkgs/by-name/gf/gfan/package.nix
index 9ca8ed038811..aa37bdbb4f37 100644
--- a/pkgs/by-name/gf/gfan/package.nix
+++ b/pkgs/by-name/gf/gfan/package.nix
@@ -72,7 +72,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Software package for computing Gröbner fans and tropical varieties";
-    license = lib.licenses.gpl2;
+    license =
+      with lib.licenses;
+      OR [
+        gpl2
+        gpl3
+      ];
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.unix;
     homepage = "http://home.math.au.dk/jensen/software/gfan/gfan.html";
