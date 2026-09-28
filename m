From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pysenz: relax authlib constraint
Date: Mon, 28 Sep 2026 22:07:22 +0000
Message-ID: <568038.patch.7867ab22de0d@nixpkgs.nixlore.dev>
In-Reply-To: <568038@nixpkgs.nixlore.dev>
References: <568038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568038/commits/7867ab22de0d4d2d1e384635171455f8a08dc2c4
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysenz/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pysenz/default.nix b/pkgs/development/python-modules/pysenz/default.nix
index dde6b1e34206..6ec4dd6657a2 100644
--- a/pkgs/development/python-modules/pysenz/default.nix
+++ b/pkgs/development/python-modules/pysenz/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     httpx
   ];
 
+  pythonRelaxDeps = [ "authlib" ];
+
   pythonImportsCheck = [ "pysenz" ];
 
   # upstream has no tests
