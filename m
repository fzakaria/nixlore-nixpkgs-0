From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-jsonschema: 4.26.0.20260518 -> 4.26.0.20261006
Date: Thu, 08 Oct 2026 19:23:46 +0000
Message-ID: <571834.patch.1de08e8d676f@nixpkgs.nixlore.dev>
In-Reply-To: <571834@nixpkgs.nixlore.dev>
References: <571834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571834/commits/1de08e8d676f4e156fbad2bb0e506ada8c3963c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-jsonschema/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-jsonschema/default.nix b/pkgs/development/python-modules/types-jsonschema/default.nix
index 5af11420f696..886b07c3accb 100644
--- a/pkgs/development/python-modules/types-jsonschema/default.nix
+++ b/pkgs/development/python-modules/types-jsonschema/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-jsonschema";
-  version = "4.26.0.20260518";
+  version = "4.26.0.20261006";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_jsonschema";
     inherit (finalAttrs) version;
-    hash = "sha256-4d1T3JemT17M3W+pg5Zm4Ju1AKjrui22/a8XifrqgaY=";
+    hash = "sha256-PrfbYbaBnUCt39qscXPnSQcafUqaQ5TwyERZjshLJQA=";
   };
 
   build-system = [ setuptools ];
