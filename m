From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.eth-abi: relax parsimonious constraint
Date: Fri, 06 Feb 2026 16:13:35 +0000
Message-ID: <487673.patch.e3101cc1eeb5@nixpkgs.nixlore.dev>
In-Reply-To: <487673@nixpkgs.nixlore.dev>
References: <487673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487673/commits/e3101cc1eeb5ca1dca27515ca07fd4bde97a7225
X-GitHub-Login: sinrohit-desco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eth-abi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/eth-abi/default.nix b/pkgs/development/python-modules/eth-abi/default.nix
index 13875854934e..4350c0851aab 100644
--- a/pkgs/development/python-modules/eth-abi/default.nix
+++ b/pkgs/development/python-modules/eth-abi/default.nix
@@ -35,6 +35,8 @@ buildPythonPackage rec {
     parsimonious
   ];
 
+  pythonRelaxDeps = [ "parsimonious" ];
+
   nativeCheckInputs = [
     hypothesis
     pytestCheckHook
