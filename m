From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pickleshare: update homepage
Date: Sun, 07 Jun 2026 21:50:35 +0000
Message-ID: <529269.patch.0b248010ed2d@nixpkgs.nixlore.dev>
In-Reply-To: <529269@nixpkgs.nixlore.dev>
References: <529269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529269/commits/0b248010ed2d604be9c4bc053f016a998232d6bf
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pickleshare/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pickleshare/default.nix b/pkgs/development/python-modules/pickleshare/default.nix
index 7d63e71a7a7a..5c6ed7feaa42 100644
--- a/pkgs/development/python-modules/pickleshare/default.nix
+++ b/pkgs/development/python-modules/pickleshare/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Tiny 'shelve'-like database with concurrency support";
-    homepage = "https://github.com/vivainio/pickleshare";
+    homepage = "https://github.com/ipython/pickleshare";
     license = lib.licenses.mit;
   };
 })
