From: "Anthony Roussel" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pbr: 7.0.1 -> 7.0.3
Date: Sun, 25 Jan 2026 14:40:12 +0000
Message-ID: <483656.patch.673813e2630e@nixpkgs.nixlore.dev>
In-Reply-To: <483656@nixpkgs.nixlore.dev>
References: <483656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483656/commits/673813e2630e937e68fcfef85f511c2f1b353251
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openstack/pbr/compare/7.0.1...7.0.3
---
 pkgs/development/python-modules/pbr/default.nix | 4 ++--
 pkgs/development/python-modules/pbr/tests.nix   | 2 ++
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pbr/default.nix b/pkgs/development/python-modules/pbr/default.nix
index 2c4d342f03e1..d0ea8d49103c 100644
--- a/pkgs/development/python-modules/pbr/default.nix
+++ b/pkgs/development/python-modules/pbr/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage rec {
   pname = "pbr";
-  version = "7.0.1";
+  version = "7.0.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-PsvLEdK4VRWI7IFrN1ax60OUGGw7aJsX4EhQ38IPflc=";
+    hash = "sha256-tGAE7DClMkZyaD7ISK7Z6PxQCw0mHUCjIpwtK7/O3Ck=";
   };
 
   build-system = [ setuptools ];
diff --git a/pkgs/development/python-modules/pbr/tests.nix b/pkgs/development/python-modules/pbr/tests.nix
index ede61b0dc11c..9f46dfe83b18 100644
--- a/pkgs/development/python-modules/pbr/tests.nix
+++ b/pkgs/development/python-modules/pbr/tests.nix
@@ -9,6 +9,7 @@
   testresources,
   testscenarios,
   virtualenv,
+  wheel,
 }:
 
 buildPythonPackage {
@@ -38,6 +39,7 @@ buildPythonPackage {
     testresources
     testscenarios
     virtualenv
+    wheel
   ];
 
   checkPhase = ''
