From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinxcontrib-openapi: fix changelog URL
Date: Thu, 05 Nov 2026 04:43:38 +0000
Message-ID: <583464.patch.476ee033fe19@nixpkgs.nixlore.dev>
In-Reply-To: <583464@nixpkgs.nixlore.dev>
References: <583464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583464/commits/476ee033fe19a622b98084f9e69eb5f0a4fd964b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tags don't use a 'v' prefix.
---
 .../python-modules/sphinxcontrib-openapi/default.nix            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
index 82d207bea4f7..c5d2f54eef10 100644
--- a/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
+++ b/pkgs/development/python-modules/sphinxcontrib-openapi/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "OpenAPI (fka Swagger) spec renderer for Sphinx";
     homepage = "https://github.com/ikalnytskyi/sphinxcontrib-openapi";
-    changelog = "https://github.com/sphinx-contrib/openapi/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/sphinx-contrib/openapi/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd0;
     maintainers = [ lib.maintainers.flokli ];
   };
