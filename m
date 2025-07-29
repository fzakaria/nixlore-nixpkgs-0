From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyscf: fix tests
Date: Tue, 29 Jul 2025 09:58:45 +0000
Message-ID: <429313.patch.558ecc122ddb@nixpkgs.nixlore.dev>
In-Reply-To: <429313@nixpkgs.nixlore.dev>
References: <429313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429313/commits/558ecc122ddb7a526ef0c69f809096e93f7efa69
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyscf/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
index 10075479f7e4..eb107f072c5c 100644
--- a/pkgs/development/python-modules/pyscf/default.nix
+++ b/pkgs/development/python-modules/pyscf/default.nix
@@ -101,9 +101,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     "pyscf/pbc/tdscf"
     "pyscf/pbc/gw"
-    "*_slow.*py"
-    "*_kproxy_.*py"
-    "test_proxy.py"
     "pyscf/nac/test/test_sacasscf.py"
     "pyscf/grad/test/test_casscf.py"
   ];
