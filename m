From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-tabulate: 0.10.0.20260508 -> 0.10.0.20261006
Date: Mon, 12 Oct 2026 20:28:18 +0000
Message-ID: <573351.patch.708ded1bea60@nixpkgs.nixlore.dev>
In-Reply-To: <573351@nixpkgs.nixlore.dev>
References: <573351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573351/commits/708ded1bea60128222f59a4762875139ad5b8970
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-tabulate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-tabulate/default.nix b/pkgs/development/python-modules/types-tabulate/default.nix
index c7de63c50d47..fa8841602948 100644
--- a/pkgs/development/python-modules/types-tabulate/default.nix
+++ b/pkgs/development/python-modules/types-tabulate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-tabulate";
-  version = "0.10.0.20260508";
+  version = "0.10.0.20261006";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_tabulate";
     inherit version;
-    hash = "sha256-jlHxWeiySXaElwauLtHcmtuo670ICxfklOu2aozJLHQ=";
+    hash = "sha256-UFu0VeM36F8s8d+lbCUyLvcAWfCVZzhhEURE+uPp6Nc=";
   };
 
   build-system = [ setuptools ];
