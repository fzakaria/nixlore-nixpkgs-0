From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.textile: fix typo
Date: Mon, 18 May 2026 22:18:14 +0000
Message-ID: <521740.patch.f5506954c86a@nixpkgs.nixlore.dev>
In-Reply-To: <521740@nixpkgs.nixlore.dev>
References: <521740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521740/commits/f5506954c86a3de126d192c4ba85518ad1764dc3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/textile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/textile/default.nix b/pkgs/development/python-modules/textile/default.nix
index bf3b989ef296..01473cc3d147 100644
--- a/pkgs/development/python-modules/textile/default.nix
+++ b/pkgs/development/python-modules/textile/default.nix
@@ -45,9 +45,9 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "textile" ];
 
   meta = {
-    description = "MOdule for generating web text";
+    description = "Module for generating web text";
     homepage = "https://github.com/textile/python-textile";
-    changelog = "https://github.com/textile/python-textile/blob/${finalAttrs.version}/CHANGELOG.textile";
+    changelog = "https://github.com/textile/python-textile/blob/${finalAttrs.src.tag}/CHANGELOG.textile";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "pytextile";
