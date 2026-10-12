From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fdk_aac: adopt by jopejoe1
Date: Mon, 12 Oct 2026 00:40:06 +0000
Message-ID: <573030.patch.db82a65e8eab@nixpkgs.nixlore.dev>
In-Reply-To: <573030@nixpkgs.nixlore.dev>
References: <573030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573030/commits/db82a65e8eab6dd1acf2c24d6124eab1b5a4e49f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fd/fdk_aac/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index 842ae140c313..d0bd98946ed9 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-quality implementation of the AAC codec from Android";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
     license = lib.licenses.fraunhofer-fdk;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.jopejoe1 ];
     platforms = lib.platforms.all;
   };
 })
