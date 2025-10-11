From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyradiomics: 3.1.0 -> 3.1.1a3
Date: Sat, 11 Oct 2025 23:55:30 +0000
Message-ID: <451181.patch.dc3b9eafda9d@nixpkgs.nixlore.dev>
In-Reply-To: <451181@nixpkgs.nixlore.dev>
References: <451181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451181/commits/dc3b9eafda9d96a3e2c3a37c07ce9679b17b226e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyradiomics/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyradiomics/default.nix b/pkgs/development/python-modules/pyradiomics/default.nix
index 1126700a431d..cb237fe78af9 100644
--- a/pkgs/development/python-modules/pyradiomics/default.nix
+++ b/pkgs/development/python-modules/pyradiomics/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pyradiomics";
-  version = "3.1.0";
+  version = "3.1.1a3";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "AIM-Harvard";
     repo = "pyradiomics";
     tag = "v${version}";
-    hash = "sha256-/qFNN63Bbq4DUZDPmwUGj1z5pY3ujsbqFJpVXbO+b8E=";
+    hash = "sha256-o+bwgS668cGUZKDLjyeqTzYc01EFGkg36t1sTDZn5rI=";
     name = "pyradiomics";
   };
 
