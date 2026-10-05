From: "Marc Jakobi" <marc@jakobi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lux-cli: bump lua to 5.5
Date: Mon, 05 Oct 2026 22:05:45 +0000
Message-ID: <570643.patch.03ac27dfb1b7@nixpkgs.nixlore.dev>
In-Reply-To: <570643@nixpkgs.nixlore.dev>
References: <570643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570643/commits/03ac27dfb1b71126f9fe03acbdc6ab0996854252
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 1da8ff924f7e..0afa496ec95c 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -7,7 +7,7 @@
   installShellFiles,
   lib,
   libgpg-error,
-  lua5_4,
+  lua5_5,
   makeWrapper,
   nix,
   openssl,
@@ -62,11 +62,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   checkInputs = [
-    lua5_4 # Test suite uses pkg-config to find Lua libs
+    lua5_5 # Test suite uses pkg-config to find Lua libs
   ];
 
   nativeCheckInputs = [
-    lua5_4
+    lua5_5
     nix
   ];
 
