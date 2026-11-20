From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-redshift: fix build with sqlparse 0.6.0
Date: Fri, 20 Nov 2026 15:57:04 +0000
Message-ID: <590897.patch.7b676e1ee5c3@nixpkgs.nixlore.dev>
In-Reply-To: <590897@nixpkgs.nixlore.dev>
References: <590897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590897/commits/7b676e1ee5c36b4f217929d3d2bd22204bdf87ad
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
---
 pkgs/development/python-modules/dbt-redshift/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/dbt-redshift/default.nix b/pkgs/development/python-modules/dbt-redshift/default.nix
index 0028792f92d9..eaf84acfe250 100644
--- a/pkgs/development/python-modules/dbt-redshift/default.nix
+++ b/pkgs/development/python-modules/dbt-redshift/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "dbt-postgres"
     "redshift-connector"
+    "sqlparse"
   ];
 
   build-system = [ hatchling ];
