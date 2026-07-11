From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] t1utils: use lib.licenses.mit-click
Date: Sat, 11 Jul 2026 11:55:01 +0000
Message-ID: <540726.patch.4e3ba84f833f@nixpkgs.nixlore.dev>
In-Reply-To: <540726@nixpkgs.nixlore.dev>
References: <540726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540726/commits/4e3ba84f833f0bde7862d4db5605d7d980fcd233
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/t1/t1utils/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/t1/t1utils/package.nix b/pkgs/by-name/t1/t1utils/package.nix
index 45c53a9135a3..50a8e06e4dfa 100644
--- a/pkgs/by-name/t1/t1utils/package.nix
+++ b/pkgs/by-name/t1/t1utils/package.nix
@@ -24,12 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
       file from a PFA or PFB font.
     '';
     homepage = "https://www.lcdf.org/type/";
-    license = {
-      shortName = "Click"; # README.md says BSD-like, see LICENSE
-      url = "https://github.com/kohler/t1utils/blob/master/LICENSE";
-      free = true;
-      redistributable = true;
-    };
+    license = lib.licenses.mit-click;
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.bjornfor ];
   };
