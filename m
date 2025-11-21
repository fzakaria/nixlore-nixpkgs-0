From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foomatic-db: 0-unstable-2025-11-20 -> 0-unstable-2025-11-22
Date: Fri, 21 Nov 2025 18:28:53 +0000
Message-ID: <463826.patch.fe9c43d1110d@nixpkgs.nixlore.dev>
In-Reply-To: <463826@nixpkgs.nixlore.dev>
References: <463826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463826/commits/fe9c43d1110dae418c02aa675923d3b4b0245fe6
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change
https://github.com/OpenPrinting/foomatic-db/pull/54
updates the `*driverUrl` of `Lexmark-2050-c2050.ppd`.
---
 pkgs/by-name/fo/foomatic-db/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 67084ebf2561..685f649bb756 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -14,15 +14,15 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "foomatic-db";
-  version = "0-unstable-2025-11-20";
+  version = "0-unstable-2025-11-22";
 
   src = fetchFromGitHub {
     # there is also a daily snapshot at the `downloadPage`,
     # but it gets deleted quickly and would provoke 404 errors
     owner = "OpenPrinting";
     repo = "foomatic-db";
-    rev = "557e7b5cc2896bc94675142c11ec4eec4b1d1dab";
-    hash = "sha256-A2sxjHHRNhB9oBTTto7T7gCQXiDy6JxmgHg+rTVz3AA=";
+    rev = "d4774d0c39bcdf970ccb335452f48d9241ec1f71";
+    hash = "sha256-r2Lb7qUoaBI1c/RVOvTuue8UkFnUbUKfBjB93qaC1pQ=";
   };
 
   buildInputs = [
