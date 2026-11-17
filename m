From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.safe-pysha3: 1.0.5 -> 1.0.7
Date: Tue, 17 Nov 2026 09:42:23 +0000
Message-ID: <589427.patch.ea08da46000d@nixpkgs.nixlore.dev>
In-Reply-To: <589427@nixpkgs.nixlore.dev>
References: <589427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589427/commits/ea08da46000d9164305d0479e3addf2f818b5823
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/5afe/pysha3/releases/tag/v1.0.7
---
 pkgs/development/python-modules/safe-pysha3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/safe-pysha3/default.nix b/pkgs/development/python-modules/safe-pysha3/default.nix
index a27c42a524e6..8f2fdf846f52 100644
--- a/pkgs/development/python-modules/safe-pysha3/default.nix
+++ b/pkgs/development/python-modules/safe-pysha3/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "safe-pysha3";
-  version = "1.0.5";
+  version = "1.0.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "safe_pysha3";
     inherit version;
-    hash = "sha256-iM6q1q9La97NL1SzGtDl5eIQ1PXsq7G9H9NTmtYbe/E=";
+    hash = "sha256-CsNAb743w8lh77RG8RferzBJQR0pim5XPMS66XMuGaE=";
   };
 
   build-system = [
