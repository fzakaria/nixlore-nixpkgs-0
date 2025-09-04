From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyowm: 3.3.0 -> 3.5.0
Date: Thu, 04 Sep 2025 09:43:23 +0000
Message-ID: <440104.patch.475acb1e4543@nixpkgs.nixlore.dev>
In-Reply-To: <440104@nixpkgs.nixlore.dev>
References: <440104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440104/commits/475acb1e45438ce3cd2f7d737a1a35184af5ad92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyowm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyowm/default.nix b/pkgs/development/python-modules/pyowm/default.nix
index b103f3e6dcd8..8b4555f9dfad 100644
--- a/pkgs/development/python-modules/pyowm/default.nix
+++ b/pkgs/development/python-modules/pyowm/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyowm";
-  version = "3.3.0";
+  version = "3.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "csparpa";
     repo = "pyowm";
     tag = version;
-    hash = "sha256-cSOhm3aDksLBChZzgw1gjUjLQkElR2/xGFMOb9K9RME=";
+    hash = "sha256-D1Cl3uWoEIUqA0R+bjRL2YgsVKj5inuBAVLJYluADg0=";
   };
 
   pythonRelaxDeps = [ "geojson" ];
