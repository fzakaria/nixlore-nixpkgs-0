From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: 3.1.5.20261122 -> 3.1.5.20261204
Date: Sat, 05 Dec 2026 03:56:50 +0000
Message-ID: <597786.patch.63ac2846c256@nixpkgs.nixlore.dev>
In-Reply-To: <597786@nixpkgs.nixlore.dev>
References: <597786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597786/commits/63ac2846c2560073d5722100c804e36454b19297
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-openpyxl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
index 30b166b68dad..32d649a1ec54 100644
--- a/pkgs/development/python-modules/types-openpyxl/default.nix
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-openpyxl";
-  version = "3.1.5.20261122";
+  version = "3.1.5.20261204";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_openpyxl";
     inherit (finalAttrs) version;
-    hash = "sha256-ELS1cgIa95P6vYdEZZTmIfyaIi5uZktrH0D9UfY43uM=";
+    hash = "sha256-u/7ulaG/QbOmJk9qOtihdG9QlEUunPC+ftsSCpAtEE0=";
   };
 
   build-system = [ setuptools ];
