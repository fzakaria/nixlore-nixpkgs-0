From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.scim2-models: 0.12.4 -> 0.12.7
Date: Wed, 02 Dec 2026 03:43:35 +0000
Message-ID: <596402.patch.e366ae8830a2@nixpkgs.nixlore.dev>
In-Reply-To: <596402@nixpkgs.nixlore.dev>
References: <596402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596402/commits/e366ae8830a2919487b6a33ec71bd319e303d16b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scim2-models/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scim2-models/default.nix b/pkgs/development/python-modules/scim2-models/default.nix
index 763ddedaddc6..e7a2c7cd0060 100644
--- a/pkgs/development/python-modules/scim2-models/default.nix
+++ b/pkgs/development/python-modules/scim2-models/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "scim2-models";
-  version = "0.12.4";
+  version = "0.12.7";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage (finalAttrs: {
     owner = "python-scim";
     repo = "scim2-models";
     tag = finalAttrs.version;
-    hash = "sha256-W3IdMFoq7jwoD3EAjT8x1MPSgHetgfXtEbjJt2h1dX4=";
+    hash = "sha256-VHaOAMaoE9JlVaXDffuRLjEVQnkGyl0j+2r1R4uNpNs=";
   };
 
   postPatch = ''
