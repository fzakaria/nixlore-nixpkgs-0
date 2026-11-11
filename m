From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] zxing-cpp: enable example binaries
Date: Wed, 11 Nov 2026 19:31:01 +0000
Message-ID: <586875.patch.2b8fafab2ea7@nixpkgs.nixlore.dev>
In-Reply-To: <586875@nixpkgs.nixlore.dev>
References: <586875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586875/commits/2b8fafab2ea796949db06608368dbb8df85cc37e
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are useful on their own
---
 pkgs/by-name/zx/zxing-cpp/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/zx/zxing-cpp/package.nix b/pkgs/by-name/zx/zxing-cpp/package.nix
index 14e612a97e7b..8593e54291d8 100644
--- a/pkgs/by-name/zx/zxing-cpp/package.nix
+++ b/pkgs/by-name/zx/zxing-cpp/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   outputs = [
+    "bin"
     "lib"
     "dev"
     "out"
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   cmakeFlags = [
     "-DZXING_BLACKBOX_TESTS=OFF"
     "-DZXING_DEPENDENCIES=LOCAL"
-    "-DZXING_EXAMPLES=OFF"
+    "-DZXING_EXAMPLES=ON"
     "-DZXING_USE_BUNDLED_ZINT=OFF"
     (lib.cmakeFeature "ZXING_WRITERS" "BOTH")
   ];
