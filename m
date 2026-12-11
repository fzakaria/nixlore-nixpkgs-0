From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyghmi: 1.6.19 -> 1.6.20
Date: Fri, 11 Dec 2026 07:44:03 +0000
Message-ID: <600657.patch.d639890e41c1@nixpkgs.nixlore.dev>
In-Reply-To: <600657@nixpkgs.nixlore.dev>
References: <600657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600657/commits/d639890e41c1c8a733339147f35bea8ffcc599f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyghmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyghmi/default.nix b/pkgs/development/python-modules/pyghmi/default.nix
index 0ab7066e2f74..f33204901648 100644
--- a/pkgs/development/python-modules/pyghmi/default.nix
+++ b/pkgs/development/python-modules/pyghmi/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage rec {
   pname = "pyghmi";
-  version = "1.6.19";
+  version = "1.6.20";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-MKCy4UWj5DKcjYaUhjXu47NHnsan7LxMw1B+bfP+WcI=";
+    hash = "sha256-W2aY32LjRfoZ5h6BHUFpK57xUvJ5Ujz8Y/PpVfRbHJ8=";
   };
 
   build-system = [
