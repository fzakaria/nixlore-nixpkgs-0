From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.accupy: fix license
Date: Sun, 04 Oct 2026 14:33:37 +0000
Message-ID: <570164.patch.0beff688ddb1@nixpkgs.nixlore.dev>
In-Reply-To: <570164@nixpkgs.nixlore.dev>
References: <570164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570164/commits/0beff688ddb14b0cdbab7adc6597742c0c4518c6
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/accupy/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/accupy/default.nix b/pkgs/development/python-modules/accupy/default.nix
index 531249d9d727..1e446f164f46 100644
--- a/pkgs/development/python-modules/accupy/default.nix
+++ b/pkgs/development/python-modules/accupy/default.nix
@@ -78,7 +78,7 @@ buildPythonPackage rec {
   meta = {
     description = "Accurate sums and dot products for Python";
     homepage = "https://github.com/nschloe/accupy";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl3Plus;
     maintainers = [ ];
   };
 }
