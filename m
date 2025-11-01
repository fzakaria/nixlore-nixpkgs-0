From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flake8-deprecated: 2.2.1 -> 2.3.0
Date: Sat, 01 Nov 2025 23:49:42 +0000
Message-ID: <457669.patch.d3cf03bb19e1@nixpkgs.nixlore.dev>
In-Reply-To: <457669@nixpkgs.nixlore.dev>
References: <457669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457669/commits/d3cf03bb19e171a3c67e0a2b6af6b335eb70b83f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/flake8-deprecated/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/flake8-deprecated/default.nix b/pkgs/development/python-modules/flake8-deprecated/default.nix
index e7601e6190bf..b2a816106518 100644
--- a/pkgs/development/python-modules/flake8-deprecated/default.nix
+++ b/pkgs/development/python-modules/flake8-deprecated/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "flake8-deprecated";
-  version = "2.2.1";
+  version = "2.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "flake8_deprecated";
     inherit version;
-    hash = "sha256-7pbKAB0coFYfqORvI+LSRgsYqGaWNzyrZE4QKuD/KqI=";
+    hash = "sha256-hM22P3NbqXbUGyY+rGy+5lv6shH4dIcl1OndlQF90ac=";
   };
 
   build-system = [ hatchling ];
