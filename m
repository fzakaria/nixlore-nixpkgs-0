From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gpgme: 2.2.0 -> 2.3.1
Date: Sat, 21 Nov 2026 05:12:07 +0000
Message-ID: <591163.patch.eae5db268d2a@nixpkgs.nixlore.dev>
In-Reply-To: <591163@nixpkgs.nixlore.dev>
References: <591163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591163/commits/eae5db268d2aeff8be5f1e49e455d9977eb3cdda
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff4c4c66ad9baf5faa4e713b25deafc041a4e63b)
---
 pkgs/by-name/gp/gpgme/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpgme/package.nix b/pkgs/by-name/gp/gpgme/package.nix
index d87c8e9e73b4..516658b874de 100644
--- a/pkgs/by-name/gp/gpgme/package.nix
+++ b/pkgs/by-name/gp/gpgme/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gpgme";
-  version = "2.2.0";
+  version = "2.3.1";
 
   outputs = [
     "out"
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnupg/gpgme/gpgme-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-cWDoDoTa/QDZVshIkcUzu3qxampU++FXSy86zwSWl3s=";
+    hash = "sha256-K/lODmd+Wo/DH3ndMj+RxUFrNvuFEFi8HovOOfJkJDQ=";
   };
 
   postPatch = ''
