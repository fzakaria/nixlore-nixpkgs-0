From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-adapters: 1.24.5 -> 1.25.0
Date: Thu, 26 Nov 2026 08:31:08 +0000
Message-ID: <593489.patch.c194a646aadd@nixpkgs.nixlore.dev>
In-Reply-To: <593489@nixpkgs.nixlore.dev>
References: <593489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593489/commits/c194a646aadddbba35c5e6f19fec0732cb053bb0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-adapters/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-adapters/default.nix b/pkgs/development/python-modules/dbt-adapters/default.nix
index fdf8811f9e71..f4c4669ec514 100644
--- a/pkgs/development/python-modules/dbt-adapters/default.nix
+++ b/pkgs/development/python-modules/dbt-adapters/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-adapters";
-  version = "1.24.5";
+  version = "1.25.0";
   pyproject = true;
 
   # missing tags on GitHub
   src = fetchPypi {
     pname = "dbt_adapters";
     inherit version;
-    hash = "sha256-h94Jag1bIZkF8QebAC8T40R/+2NVj088W3J4Zw0Ziss=";
+    hash = "sha256-EsA1pf74eiFCCo+C+Gtn4qaw/tkh6sew1mWucjVBZic=";
   };
 
   build-system = [ hatchling ];
