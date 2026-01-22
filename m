From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.iso4217: 1.14 -> 1.15
Date: Thu, 22 Jan 2026 19:20:13 +0000
Message-ID: <482781.patch.3ca0dc335e37@nixpkgs.nixlore.dev>
In-Reply-To: <482781@nixpkgs.nixlore.dev>
References: <482781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482781/commits/3ca0dc335e3793927a8bc48bf6d84e598ca97464
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/iso4217/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iso4217/default.nix b/pkgs/development/python-modules/iso4217/default.nix
index 1750ab27d75d..53405cb97fb8 100644
--- a/pkgs/development/python-modules/iso4217/default.nix
+++ b/pkgs/development/python-modules/iso4217/default.nix
@@ -16,14 +16,14 @@ let
 in
 buildPythonPackage rec {
   pname = "iso4217";
-  version = "1.14";
+  version = "1.15";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dahlia";
     repo = "iso4217";
     tag = version;
-    hash = "sha256-lGXNSUBv/So3UgqXQ5AksqrCJVoyU8icDCfOda7Y5BE=";
+    hash = "sha256-YhYCCGMj5q+QeXWElysONbFkCVkcQeOPy/Tk4+fyNLk=";
   };
 
   build-system = [ setuptools ];
