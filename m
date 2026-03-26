From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vit: 2.3.3 -> 2.3.4
Date: Thu, 26 Mar 2026 01:48:41 +0000
Message-ID: <503560.patch.69533f60ee18@nixpkgs.nixlore.dev>
In-Reply-To: <503560@nixpkgs.nixlore.dev>
References: <503560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503560/commits/69533f60ee180d9253b4c81c7f3d60b46a022a87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vit/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vit/package.nix b/pkgs/by-name/vi/vit/package.nix
index d0ca54807a2f..ab99ca305fd3 100644
--- a/pkgs/by-name/vi/vit/package.nix
+++ b/pkgs/by-name/vi/vit/package.nix
@@ -10,13 +10,13 @@ with python3Packages;
 
 buildPythonApplication (finalAttrs: {
   pname = "vit";
-  version = "2.3.3";
+  version = "2.3.4";
   pyproject = true;
   disabled = lib.versionOlder python.version "3.7";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-+lrXGfhoB4z5IWkJTXMIm3GGVPfNGO9lUB3uFTx8hDY=";
+    hash = "sha256-NGohCqDedUz3ra9zcjv30syO51Tut4XrGDcNM/dOXOI=";
   };
 
   build-system = with python3Packages; [ setuptools ];
