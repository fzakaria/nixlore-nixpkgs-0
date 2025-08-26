From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-multiapi-storage: fix import check
Date: Tue, 26 Aug 2025 09:33:36 +0000
Message-ID: <437062.patch.0b1f71b5d57d@nixpkgs.nixlore.dev>
In-Reply-To: <437062@nixpkgs.nixlore.dev>
References: <437062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437062/commits/0b1f71b5d57ddb2ac2987704fb68b070f3542c9b
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

v1 of the SDK was removed in v1.5.0, new lib path is storagev2.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 .../python-modules/azure-multiapi-storage/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/azure-multiapi-storage/default.nix b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
index 5482d0817956..853b5ae3d2d7 100644
--- a/pkgs/development/python-modules/azure-multiapi-storage/default.nix
+++ b/pkgs/development/python-modules/azure-multiapi-storage/default.nix
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [
-    "azure.multiapi.storage"
+    "azure.multiapi.storagev2"
   ];
 
   meta = {
