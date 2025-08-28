From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-air-control: 2.1.0 -> 2.3.0
Date: Thu, 28 Aug 2025 04:42:42 +0000
Message-ID: <437782.patch.a3a5809c1db0@nixpkgs.nixlore.dev>
In-Reply-To: <437782@nixpkgs.nixlore.dev>
References: <437782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437782/commits/a3a5809c1db01ded78faa0e8129b8a7cc8ac5ad5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-air-control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-air-control/default.nix b/pkgs/development/python-modules/py-air-control/default.nix
index 2cb2e82edf54..09723e958f4c 100644
--- a/pkgs/development/python-modules/py-air-control/default.nix
+++ b/pkgs/development/python-modules/py-air-control/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "py-air-control";
-  version = "2.1.0";
+  version = "2.3.0";
   format = "setuptools";
   disabled = isPy27;
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "rgerganov";
     repo = "py-air-control";
     rev = "v${version}";
-    sha256 = "0mkggl5hwmj90djxbbz4svim6iv7xl8k324cb4rlc75p5rgcdwmh";
+    sha256 = "sha256-3Qk1cmF31vJhUEckjfbYM9IDgD+gVkZtQlXel8iP/b8=";
   };
 
   propagatedBuildInputs = [
