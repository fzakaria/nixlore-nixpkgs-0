From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.geodatasets: 2024.8.0 -> 2025.12.0
Date: Sun, 14 Dec 2025 00:51:24 +0000
Message-ID: <470571.patch.d98c92a36ae7@nixpkgs.nixlore.dev>
In-Reply-To: <470571@nixpkgs.nixlore.dev>
References: <470571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470571/commits/d98c92a36ae7d9298ec05ea266d3323905693a24
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/geodatasets/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geodatasets/default.nix b/pkgs/development/python-modules/geodatasets/default.nix
index c6f941755078..ce2ac4e968c0 100644
--- a/pkgs/development/python-modules/geodatasets/default.nix
+++ b/pkgs/development/python-modules/geodatasets/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "geodatasets";
-  version = "2024.8.0";
+  version = "2025.12.0";
   pyproject = true;
   disabled = pythonOlder "3.8";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "geopandas";
     repo = "geodatasets";
     tag = version;
-    hash = "sha256-GJ7RyFlohlRz0RbQ80EewZUmIX9CJkSfUMY/uMNTtEM=";
+    hash = "sha256-F5cGmcUKbIy35Lx50WFV7hVDmWwWCk66EScx8YW2OTE=";
   };
 
   build-system = [ setuptools-scm ];
