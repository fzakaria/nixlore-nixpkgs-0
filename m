From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weblate: 2026.6.1 -> 2026.9.1
Date: Mon, 14 Sep 2026 10:26:51 +0000
Message-ID: <563163.patch.202ad577d3cf@nixpkgs.nixlore.dev>
In-Reply-To: <563163@nixpkgs.nixlore.dev>
References: <563163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563163/commits/202ad577d3cf6b3bf63ef198b4abece27889060f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/WeblateOrg/weblate/compare/weblate-2026.6.1...weblate-2026.9.1

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-2026.9.1
---
 pkgs/by-name/we/weblate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index 9785ff80051c..2c18889f83e0 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -50,7 +50,7 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "weblate";
-  version = "2026.6.1";
+  version = "2026.9.1";
   pyproject = true;
 
   outputs = [
@@ -62,7 +62,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${finalAttrs.version}";
-    hash = "sha256-7dhEkU2sVIjMPPR/0U2sMFXG6bl8s5WDvw8MyZZhqNE=";
+    hash = "sha256-T28Qq4iAjm14Lj2i1+db9mpCw7BOSLNbygrbnuViI3U=";
   };
 
   postPatch = ''
