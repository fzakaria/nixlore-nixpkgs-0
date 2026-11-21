From: "Isa" <hi@f2k1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] etherpad-lite: 3.3.20 -> 3.3.21
Date: Sat, 21 Nov 2026 18:51:39 +0000
Message-ID: <591417.patch.08706988e7e6@nixpkgs.nixlore.dev>
In-Reply-To: <591417@nixpkgs.nixlore.dev>
References: <591417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591417/commits/08706988e7e69c6f1391cf6385045d6af54246d9
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etherpad-lite/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/et/etherpad-lite/package.nix b/pkgs/by-name/et/etherpad-lite/package.nix
index 630fb226c451..21918463b969 100644
--- a/pkgs/by-name/et/etherpad-lite/package.nix
+++ b/pkgs/by-name/et/etherpad-lite/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "etherpad-lite";
-  version = "3.3.20";
+  version = "3.3.21";
 
   src = fetchFromGitHub {
     owner = "ether";
     repo = "etherpad";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-u76b3aD//TjHRrtPHxGDwBdavsnrupIE1LDPwx8By9s=";
+    hash = "sha256-J9GMOpe9trtx9vpKrPpKk/a7MlTEcjBUvRnvzYkNTsI=";
   };
 
   patches = [
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-wCI1/RYjU7e8aklysnGqrDnkBWWwcLXP9XhmhXsB9ik=";
+    hash = "sha256-t8IblXOfW8C8m1LPFhi3CtWYqkgIZLcUj0oz8z9GXAU=";
   };
 
   nativeBuildInputs = [
