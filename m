From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.standardwebhooks: 1.0.0 -> 1.0.1
Date: Sat, 21 Feb 2026 17:46:19 +0000
Message-ID: <492827.patch.c63a36f4007f@nixpkgs.nixlore.dev>
In-Reply-To: <492827@nixpkgs.nixlore.dev>
References: <492827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492827/commits/c63a36f4007fb1631d021e0b9fde4808be8979dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/standardwebhooks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/standardwebhooks/default.nix b/pkgs/development/python-modules/standardwebhooks/default.nix
index 889fd1dc7548..2cdc15003009 100644
--- a/pkgs/development/python-modules/standardwebhooks/default.nix
+++ b/pkgs/development/python-modules/standardwebhooks/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "standardwebhooks";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-2UuZwNzqhBVuA62tlPjboy1UVMxo4S7CyCQFG1W7Z/8=";
+    hash = "sha256-tVe7LksWraF5pRfsD+bL7FrPl2xWGZIr8pxFf4mkUb0=";
   };
 
   build-system = [ setuptools ];
