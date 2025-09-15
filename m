From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] python3Packages.wheel-inspect: 1.7.2 -> 1.8.0
Date: Mon, 15 Sep 2025 03:52:01 +0000
Message-ID: <443053.patch.a4b99a261d9a@nixpkgs.nixlore.dev>
In-Reply-To: <443053@nixpkgs.nixlore.dev>
References: <443053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443053/commits/a4b99a261d9a4e0b1679930281b7c8fd800b6c47
X-GitHub-Login: dmadisetti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/wheelodex/wheel-inspect/releases/tag/v1.8.0

This commit was automatically generated using update-python-libraries.
---
 pkgs/development/python-modules/wheel-inspect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/wheel-inspect/default.nix b/pkgs/development/python-modules/wheel-inspect/default.nix
index 1548262e6ffd..f59d16e1709e 100644
--- a/pkgs/development/python-modules/wheel-inspect/default.nix
+++ b/pkgs/development/python-modules/wheel-inspect/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "wheel-inspect";
-  version = "1.7.2";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jwodder";
     repo = "wheel-inspect";
     tag = "v${version}";
-    hash = "sha256-Mdw9IlY/2qDlb5FumNH+VHmg7vrUzo3vn+03QsUGgo8=";
+    hash = "sha256-yECgJLShCLiEyZmw9azNP5lwLeas10AfRu/RVMQGejg=";
   };
 
   pythonRelaxDeps = [
