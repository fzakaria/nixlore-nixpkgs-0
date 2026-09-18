From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.catkin-pkg: 1.1.0 -> 1.1.1
Date: Fri, 18 Sep 2026 06:46:57 +0000
Message-ID: <564457.patch.54bd08a3dc3b@nixpkgs.nixlore.dev>
In-Reply-To: <564457@nixpkgs.nixlore.dev>
References: <564457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564457/commits/54bd08a3dc3b3eb9a0461d410a3af1831d62fd68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catkin-pkg/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/catkin-pkg/default.nix b/pkgs/development/python-modules/catkin-pkg/default.nix
index 5a9e4894eb52..d45e5b5ac22f 100644
--- a/pkgs/development/python-modules/catkin-pkg/default.nix
+++ b/pkgs/development/python-modules/catkin-pkg/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "catkin-pkg";
-  version = "1.1.0";
+  version = "1.1.1";
 
   pyproject = true;
 
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "ros-infrastructure";
     repo = "catkin_pkg";
     tag = version;
-    hash = "sha256-V4iurFt1WmY2jXy0A4Qa2eKMCWmR+Hs3d9pru0/zUSM=";
+    hash = "sha256-g259RzK7CfFOUJNAXUolrAgRUoKkvlKRy3LyCmrya2E=";
   };
 
   build-system = [ setuptools ];
