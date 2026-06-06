From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jsonrpclib-pelix: 1.0.0 -> 1.1.0
Date: Sat, 06 Jun 2026 11:11:58 +0000
Message-ID: <528757.patch.d1af90a2286b@nixpkgs.nixlore.dev>
In-Reply-To: <528757@nixpkgs.nixlore.dev>
References: <528757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528757/commits/d1af90a2286b74025bb4f5821f334b266c01ee2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonrpclib-pelix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
index dd899a95a12b..b245fd9e038d 100644
--- a/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
+++ b/pkgs/development/python-modules/jsonrpclib-pelix/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "jsonrpclib-pelix";
-  version = "1.0.0";
+  version = "1.1.0";
   pyproject = true;
   build-system = [ hatchling ];
 
   src = fetchPypi {
     pname = "jsonrpclib_pelix";
     inherit version;
-    hash = "sha256-Wx6hTabjcdur7bGr7QqLoc9ZZCg1DNnQGI88bGyO94Q=";
+    hash = "sha256-N5o8mz3UeHJ0GVh6p88Uu2/w5kMB3swP+pj3EPa/7B4=";
   };
 
   doCheck = false; # test_suite="tests" in setup.py but no tests in pypi.
