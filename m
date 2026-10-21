From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unihan-database: 17.0.0 -> 18.0.0
Date: Wed, 21 Oct 2026 13:10:52 +0000
Message-ID: <576826.patch.9fb90ad7c3d1@nixpkgs.nixlore.dev>
In-Reply-To: <576826@nixpkgs.nixlore.dev>
References: <576826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576826/commits/9fb90ad7c3d1084853992de9f804b3a7e7cb6327
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unihan-database/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unihan-database/package.nix b/pkgs/by-name/un/unihan-database/package.nix
index 58182ff87d91..b58bcdd9ce10 100644
--- a/pkgs/by-name/un/unihan-database/package.nix
+++ b/pkgs/by-name/un/unihan-database/package.nix
@@ -7,11 +7,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "unihan-database";
-  version = "17.0.0";
+  version = "18.0.0";
 
   src = fetchurl {
     url = "https://www.unicode.org/Public/${finalAttrs.version}/ucd/Unihan.zip";
-    hash = "sha256-96SLK1Raz6p3stYHrih0dATOArrv7hY5bF0teo7zS14=";
+    hash = "sha256-TJPqnB9jZFFymoQJePFmelOIavN7qFT9zOEJchxj1D4=";
   };
 
   nativeBuildInputs = [
