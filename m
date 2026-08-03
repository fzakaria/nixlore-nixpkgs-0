From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.simple-dftd3: fix pname
Date: Mon, 03 Aug 2026 13:08:24 +0000
Message-ID: <548815.patch.e2bc1679b618@nixpkgs.nixlore.dev>
In-Reply-To: <548815@nixpkgs.nixlore.dev>
References: <548815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548815/commits/e2bc1679b618a95e416668b7313e5603472f011f
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname must the same as in pyproject.toml (which is set to "dftd3").
---
 .../libraries/science/chemistry/simple-dftd3/python.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
index 9048ff6281ae..dae7c45ed3a7 100644
--- a/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
+++ b/pkgs/development/libraries/science/chemistry/simple-dftd3/python.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage {
   inherit (simple-dftd3)
-    pname
     version
     src
     meta
     ;
 
+  pname = "dftd3";
   pyproject = true;
 
   build-system = [
