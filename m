From: "Nathanael Robbins" <31457698+robbins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyghidra: add meta.mainProgram
Date: Wed, 02 Sep 2026 19:46:04 +0000
Message-ID: <559263.patch.17ae66034d70@nixpkgs.nixlore.dev>
In-Reply-To: <559263@nixpkgs.nixlore.dev>
References: <559263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559263/commits/17ae66034d70aae8d974788c41bf4747bca04a5c
X-GitHub-Login: robbins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyghidra/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
index e915aeaa0785..51bc4fe5f384 100644
--- a/pkgs/development/python-modules/pyghidra/default.nix
+++ b/pkgs/development/python-modules/pyghidra/default.nix
@@ -55,6 +55,7 @@ buildPythonPackage (finalAttrs: {
     description = "Native CPython for Ghidra";
     homepage = "https://pypi.org/project/pyghidra";
     license = lib.licenses.asl20;
+    mainProgram = "pyghidra";
     maintainers = with lib.maintainers; [ fab ];
   };
 })
