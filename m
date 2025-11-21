From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] foomatic-db: 0-unstable-2024-12-05 -> 0-unstable-2025-11-20
Date: Fri, 21 Nov 2025 18:28:52 +0000
Message-ID: <463826.patch.e30abd26090d@nixpkgs.nixlore.dev>
In-Reply-To: <463826@nixpkgs.nixlore.dev>
References: <463826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463826/commits/e30abd26090dfe0fa92e685f012fef7c62e5a16d
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/pull/53
affects printer driver metadata and
does not modify generated ppd files
(in `foomatic-db` or in `foomatic-db-ppds`) in any way.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index da5d1edae061..67084ebf2561 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -14,15 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2024-12-05";
+  version = "0-unstable-2025-11-20";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "9a7a08318598fea569cf073489709899c9af6143";
-    hash = "sha256-7vvJPhUa4oDe101Iv897LoChNIcdTa4LviLUndHxWtw=";
+    rev = "557e7b5cc2896bc94675142c11ec4eec4b1d1dab";
+    hash = "sha256-A2sxjHHRNhB9oBTTto7T7gCQXiDy6JxmgHg+rTVz3AA=";
   };
 
   buildInputs = [
