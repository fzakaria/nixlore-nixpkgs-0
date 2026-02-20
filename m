From: "Subhrajyoti Sen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maestro: 2.1.0 -> 2.2.0
Date: Fri, 20 Feb 2026 20:23:18 +0000
Message-ID: <492575.patch.2c4fe26f519f@nixpkgs.nixlore.dev>
In-Reply-To: <492575@nixpkgs.nixlore.dev>
References: <492575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492575/commits/2c4fe26f519f56119a9c5724f2bfa7c1209c8aea
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maestro/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/maestro/package.nix b/pkgs/by-name/ma/maestro/package.nix
index 471c991ef792..50cc102b6035 100644
--- a/pkgs/by-name/ma/maestro/package.nix
+++ b/pkgs/by-name/ma/maestro/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maestro";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "https://github.com/mobile-dev-inc/maestro/releases/download/cli-${finalAttrs.version}/maestro.zip";
-    hash = "sha256-lzw01d/rXnRs6/Eo34qAA/9HG2FGsjy7rEHJqjbfEGY=";
+    hash = "sha256-beUB0uit8tYPS2sxdNxLXjk/LyYXJF01CmWWJ9zLCSI=";
   };
 
   dontUnpack = true;
