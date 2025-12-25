From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urlman: 2.0.1 -> 2.0.3
Date: Thu, 25 Dec 2025 11:31:14 +0000
Message-ID: <474074.patch.bab71881751a@nixpkgs.nixlore.dev>
In-Reply-To: <474074@nixpkgs.nixlore.dev>
References: <474074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474074/commits/bab71881751aa5b4970fab2b35b80558113fa810
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/urlman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urlman/default.nix b/pkgs/development/python-modules/urlman/default.nix
index 2198decd752d..f5b3cb472e0e 100644
--- a/pkgs/development/python-modules/urlman/default.nix
+++ b/pkgs/development/python-modules/urlman/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "urlman";
-  version = "2.0.1";
+  version = "2.0.3";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "andrewgodwin";
     repo = "urlman";
     rev = version;
-    hash = "sha256-p6lRuMHM2xJrlY5LDa0XLCGQPDE39UwCouK6e0U9zJE=";
+    hash = "sha256-uhIFH8/zRTIGV4ABO+0frp0z8voWl5Ji6rSVRzcx4Og=";
   };
 
   pythonImportsCheck = [ "urlman" ];
