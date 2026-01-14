From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foomatic-db: 0-unstable-2025-11-22 -> 0-unstable-2026-01-13
Date: Wed, 14 Jan 2026 16:26:04 +0000
Message-ID: <480080.patch.15facab82ead@nixpkgs.nixlore.dev>
In-Reply-To: <480080@nixpkgs.nixlore.dev>
References: <480080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480080/commits/15facab82ead0afe918c72021149c1da0e62c6cb
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/pull/57
affects printer driver metadata and
does not modify generated ppd files
(in `foomatic-db` or in `foomatic-db-ppds`) in any way.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 685f649bb756..0fd0492f58a9 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -14,15 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2025-11-22";
+  version = "0-unstable-2026-01-13";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "d4774d0c39bcdf970ccb335452f48d9241ec1f71";
-    hash = "sha256-r2Lb7qUoaBI1c/RVOvTuue8UkFnUbUKfBjB93qaC1pQ=";
+    rev = "abdfdb89a56edb0d1b7e0de2e01ce30cd0dbed22";
+    hash = "sha256-D0ULsTIVv7rJWdgK9EqH7visZoJONc8zGsV0r1uVNKE=";
   };
 
   buildInputs = [
