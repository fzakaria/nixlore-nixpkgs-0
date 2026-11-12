From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.snowflake-core: 1.13.1 -> 1.15.0
Date: Thu, 12 Nov 2026 21:55:39 +0000
Message-ID: <587395.patch.daf9fad7a838@nixpkgs.nixlore.dev>
In-Reply-To: <587395@nixpkgs.nixlore.dev>
References: <587395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587395/commits/daf9fad7a83813fe4d22cb6fc507c485bdedca6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/snowflake-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-core/default.nix b/pkgs/development/python-modules/snowflake-core/default.nix
index 50c55af79985..926a6d598de1 100644
--- a/pkgs/development/python-modules/snowflake-core/default.nix
+++ b/pkgs/development/python-modules/snowflake-core/default.nix
@@ -13,13 +13,13 @@
 
 buildPythonPackage rec {
   pname = "snowflake-core";
-  version = "1.13.1";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "snowflake_core";
     inherit version;
-    hash = "sha256-nweqQPd/HjAvGIEkh6+v1J9/0rSTkuoD8RW8WrbLABU=";
+    hash = "sha256-0YGCOnhyfuexSWRhcS+fDD9kNluVr1SOmBBPIKF9lpg=";
   };
 
   build-system = [ hatchling ];
