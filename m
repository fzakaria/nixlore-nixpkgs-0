From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libzip: 1.11.4 -> 1.12.1
Date: Thu, 08 Oct 2026 00:36:27 +0000
Message-ID: <571557.patch.369636a15865@nixpkgs.nixlore.dev>
In-Reply-To: <571557@nixpkgs.nixlore.dev>
References: <571557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571557/commits/369636a15865ece30e3bdbc14b5ff2ff01f6f117
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libzip/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libzip/package.nix b/pkgs/by-name/li/libzip/package.nix
index daaa09933718..43f4f1f99f3d 100644
--- a/pkgs/by-name/li/libzip/package.nix
+++ b/pkgs/by-name/li/libzip/package.nix
@@ -19,11 +19,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libzip";
-  version = "1.11.4";
+  version = "1.12.1";
 
   src = fetchurl {
     url = "https://libzip.org/download/libzip-${finalAttrs.version}.tar.gz";
-    hash = "sha256-guny8kIfnXwkZrvDFzzQlZWojqN9sNVZqdCi3GDcci4=";
+    hash = "sha256-O2b+ksvHaNjU0W4UJ7+3OZ4V2cJ5XC/EguezCmMypCI=";
   };
 
   outputs = [
