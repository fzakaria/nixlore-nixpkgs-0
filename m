From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] starlark: 0-unstable-2025-07-17 -> 0-unstable-2025-08-04
Date: Sat, 09 Aug 2025 14:36:54 +0000
Message-ID: <432278.patch.56a9522b1473@nixpkgs.nixlore.dev>
In-Reply-To: <432278@nixpkgs.nixlore.dev>
References: <432278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432278/commits/56a9522b14730713c8ed725a6c7b1897e05197c8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/starlark/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/starlark/package.nix b/pkgs/by-name/st/starlark/package.nix
index c0913d6b7e60..61f58ec128f8 100644
--- a/pkgs/by-name/st/starlark/package.nix
+++ b/pkgs/by-name/st/starlark/package.nix
@@ -6,13 +6,13 @@
 }:
 buildGoModule {
   pname = "starlark";
-  version = "0-unstable-2025-07-17";
+  version = "0-unstable-2025-08-04";
 
   src = fetchFromGitHub {
     owner = "google";
     repo = "starlark-go";
-    rev = "336a4b3a6d1d23d37a9ac38a44af558c94c2f37a";
-    hash = "sha256-FXZCwGS/OaVwYa6q14OSLYvntYItfwRvn0M/P8rbnNg=";
+    rev = "3c9dc17c5f2e062f7d7b8b4237e571810e9c6445";
+    hash = "sha256-hNP2kt6X46WpyQ4eDFU+mGP4x5H6sD3PC+BRD3AUgbo=";
   };
 
   vendorHash = "sha256-8drlCBy+KROyqXzm/c+HBe/bMVOyvwRoLHxOApJhMfo=";
