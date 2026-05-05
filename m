From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bozohttpd: 20240126 -> 20260503
Date: Tue, 05 May 2026 00:35:04 +0000
Message-ID: <516691.patch.92200067e3af@nixpkgs.nixlore.dev>
In-Reply-To: <516691@nixpkgs.nixlore.dev>
References: <516691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516691/commits/92200067e3af35cb133eaa9b2bbf9b785ac08824
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bozohttpd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bo/bozohttpd/package.nix b/pkgs/by-name/bo/bozohttpd/package.nix
index b1b3c5407233..2cdd6a122634 100644
--- a/pkgs/by-name/bo/bozohttpd/package.nix
+++ b/pkgs/by-name/bo/bozohttpd/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bozohttpd";
-  version = "20240126";
+  version = "20260503";
 
   # bozohttpd is developed in-tree in pkgsrc, canonical hashes can be found at:
   # http://cvsweb.netbsd.org/bsdweb.cgi/pkgsrc/www/bozohttpd/distinfo
   src = fetchurl {
     url = "http://eterna23.net/bozohttpd/bozohttpd-${finalAttrs.version}.tar.bz2";
-    hash = "sha512-fr1PnyYAS3wkpmj/npRC3A87UL9LIXw4thlM4GfrtlJbuX5EkWGVJnHJW/EmYp7z+N91dcdRJgdO79l6WJsKpg==";
+    hash = "sha512-pK92Z9QmTWdR0gp56SjZesEwibz3rLShbdiPfAyqKrLCS3PpQQpeLXv/wqvR7N8/GybmzM6Bp8STj6ZO1IjqEw==";
   };
 
   buildInputs = [
