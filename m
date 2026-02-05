From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.eth-abi: relax parsimonious constraint
Date: Thu, 05 Feb 2026 01:24:57 +0000
Message-ID: <487095.patch.e3101cc1eeb5@nixpkgs.nixlore.dev>
In-Reply-To: <487095@nixpkgs.nixlore.dev>
References: <487095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487095/commits/e3101cc1eeb5ca1dca27515ca07fd4bde97a7225
X-GitHub-Login: RossSmyth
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
