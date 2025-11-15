From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ds-analysis-lib: 6.0.0b3 -> 6.0.0b5
Date: Sat, 15 Nov 2025 21:20:32 +0000
Message-ID: <462044.patch.144bf52449d9@nixpkgs.nixlore.dev>
In-Reply-To: <462044@nixpkgs.nixlore.dev>
References: <462044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462044/commits/144bf52449d9b89787170d669d010d6eef845669
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ds-analysis-lib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index 66df91b9d28e..8f345e1c0fe6 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "ds-analysis-lib";
-  version = "6.0.0b3";
+  version = "6.0.0b5";
   pyproject = true;
 
   # pypi because library is embedded into another project's repo
   src = fetchPypi {
     inherit version;
     pname = "ds_analysis_lib";
-    hash = "sha256-XZZzAxQJk65Xoq6z2OadlHUN0REYTjKmSvwz17tvVqc=";
+    hash = "sha256-T5954GjycGMn4cz4YZltGEYUShjPGJa2W3UqVBM9n8w=";
   };
 
   build-system = [ setuptools ];
