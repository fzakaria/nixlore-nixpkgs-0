From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.dbt-adapters: 1.22.10 -> 1.24.2
Date: Thu, 14 May 2026 05:56:19 +0000
Message-ID: <520013.patch.0d75553d6baf@nixpkgs.nixlore.dev>
In-Reply-To: <520013@nixpkgs.nixlore.dev>
References: <520013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520013/commits/0d75553d6baf8e601d329c1250cf632a630cc7d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dbt-adapters/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-adapters/default.nix b/pkgs/development/python-modules/dbt-adapters/default.nix
index 307c83a50af9..344913b0c065 100644
--- a/pkgs/development/python-modules/dbt-adapters/default.nix
+++ b/pkgs/development/python-modules/dbt-adapters/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "dbt-adapters";
-  version = "1.22.10";
+  version = "1.24.2";
   pyproject = true;
 
   # missing tags on GitHub
   src = fetchPypi {
     pname = "dbt_adapters";
     inherit version;
-    hash = "sha256-KPyp+cLzEHBs4CyPew8pftyhTWvZeteSiqxVr0zily8=";
+    hash = "sha256-+ycUGs360RiLy1hOm5sZdsua5xhhj8rBMmYP2uubEaQ=";
   };
 
   build-system = [ hatchling ];
