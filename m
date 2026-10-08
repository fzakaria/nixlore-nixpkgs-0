From: "Simon Hauser" <simon.hauser@helsinki-systems.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: 2.6.13 -> 2.7.1
Date: Thu, 08 Oct 2026 13:57:28 +0000
Message-ID: <571736.patch.92e7b409cfd6@nixpkgs.nixlore.dev>
In-Reply-To: <571736@nixpkgs.nixlore.dev>
References: <571736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571736/commits/92e7b409cfd62177ae1d4b6f72a831d41e8ba195
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://openldap.org/doc/admin27/appendix-changes.html
---
 pkgs/by-name/op/openldap/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index df6e76264902..c156dff619ad 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -22,11 +22,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openldap";
-  version = "2.6.13";
+  version = "2.7.1";
 
   src = fetchurl {
     url = "https://www.openldap.org/software/download/OpenLDAP/openldap-release/openldap-${finalAttrs.version}.tgz";
-    hash = "sha256-1pO0lRekLvuFoaNkoxCu0WpT1CjRtGwNMe8/unj8tlY=";
+    hash = "sha256-JT24DzASWOppzaEYR2bVc5W4Nqqr9BFX6wMW6w+sE0E=";
   };
 
   patches = [
