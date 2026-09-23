From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fetchmail: 6.6.7 -> 6.6.10
Date: Wed, 23 Sep 2026 12:43:45 +0000
Message-ID: <566181.patch.ce69f15b6a3c@nixpkgs.nixlore.dev>
In-Reply-To: <566181@nixpkgs.nixlore.dev>
References: <566181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566181/commits/ce69f15b6a3c933eff78bba3d1f1109cb152ae4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fetchmail/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fe/fetchmail/package.nix b/pkgs/by-name/fe/fetchmail/package.nix
index 8b4e96b3494d..457c9b1742de 100644
--- a/pkgs/by-name/fe/fetchmail/package.nix
+++ b/pkgs/by-name/fe/fetchmail/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "fetchmail";
-  version = "6.6.7";
+  version = "6.6.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/fetchmail/fetchmail-${finalAttrs.version}.tar.xz";
-    hash = "sha256-vs6KqqaOAp7tn9Vf/9Ktx91s1elXTVv5Li2SCL2XqIE=";
+    hash = "sha256-8y8ez9uZokO29/710bX1rqwrsKRc4BYlUtYGPbO0gHM=";
   };
 
   buildInputs = [
