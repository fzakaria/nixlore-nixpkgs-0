From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyshp: 3.0.3 -> 3.0.9
Date: Sat, 23 May 2026 03:00:43 +0000
Message-ID: <523215.patch.4157c585ca6b@nixpkgs.nixlore.dev>
In-Reply-To: <523215@nixpkgs.nixlore.dev>
References: <523215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523215/commits/4157c585ca6ba5cca6cb11d1e9cd81f5bdce13fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyshp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyshp/default.nix b/pkgs/development/python-modules/pyshp/default.nix
index 00562446c71e..1763c567d661 100644
--- a/pkgs/development/python-modules/pyshp/default.nix
+++ b/pkgs/development/python-modules/pyshp/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pyshp";
-  version = "3.0.3";
+  version = "3.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GeospatialPython";
     repo = "pyshp";
     tag = version;
-    hash = "sha256-LsiTJpcO6KYZb3D6ysBWimFS1zEr0vQ9E9cOcC1jdLo=";
+    hash = "sha256-H9CRudcg/9VbfSjoUUhLnYfrFozu6ZI5/Mcy8GOdRNw=";
   };
 
   build-system = [ hatchling ];
