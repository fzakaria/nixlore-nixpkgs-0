From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aprutil: 1.6.5 -> 1.6.6
Date: Tue, 03 Nov 2026 02:36:31 +0000
Message-ID: <582522.patch.91f07b1cd434@nixpkgs.nixlore.dev>
In-Reply-To: <582522@nixpkgs.nixlore.dev>
References: <582522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582522/commits/91f07b1cd434e6a23cae4796aba97d99b9e81042
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aprutil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ap/aprutil/package.nix b/pkgs/by-name/ap/aprutil/package.nix
index 176737717b5f..ec57dd7604cd 100644
--- a/pkgs/by-name/ap/aprutil/package.nix
+++ b/pkgs/by-name/ap/aprutil/package.nix
@@ -24,11 +24,11 @@ assert ldapSupport -> openldap != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "apr-util";
-  version = "1.6.5";
+  version = "1.6.6";
 
   src = fetchurl {
     url = "mirror://apache/apr/apr-util-${finalAttrs.version}.tar.bz2";
-    sha256 = "sha256-lt4d1vagR20tLnlkkm2MHdw7sOIQ4bGBLTulpFSjkuI=";
+    sha256 = "sha256-qnfdJfA2cxtyRqu/vr5syBO0J5m2LIdLyCvU4fkPKRg=";
   };
 
   patches = [
