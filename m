From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.docling-core: 2.90.0 -> 2.92.0
Date: Mon, 10 Aug 2026 12:14:02 +0000
Message-ID: <551109.patch.e3a9b824fe28@nixpkgs.nixlore.dev>
In-Reply-To: <551109@nixpkgs.nixlore.dev>
References: <551109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551109/commits/e3a9b824fe2878874bc57f3c06ec66ba70117e0c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 483088d3c772..10c74d1cfa2e 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -37,7 +37,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-core";
-  version = "2.90.0";
+  version = "2.92.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     owner = "docling-project";
     repo = "docling-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-giPdZKVwR+Gvo4hpn/hUhACMuZwCEqhZwqph+wOrqgk=";
+    hash = "sha256-OD9cB1WaFaQcbRnYJ3wsMROSjTb4Jgy6t3W0pJDO0DA=";
   };
 
   build-system = [
