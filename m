From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cma: 4.4.0 -> 4.4.1
Date: Tue, 16 Dec 2025 23:31:24 +0000
Message-ID: <471489.patch.6d663e5b7ec0@nixpkgs.nixlore.dev>
In-Reply-To: <471489@nixpkgs.nixlore.dev>
References: <471489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471489/commits/6d663e5b7ec05778e30a8582e64b3e910083b216
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHANGELOG: https://github.com/CMA-ES/pycma/releases/tag/r4.4.1
DIFF: https://github.com/CMA-ES/pycma/compare/r4.4.0...r4.4.1
---
 pkgs/development/python-modules/cma/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cma/default.nix b/pkgs/development/python-modules/cma/default.nix
index 829d15efad6b..23e532bee108 100644
--- a/pkgs/development/python-modules/cma/default.nix
+++ b/pkgs/development/python-modules/cma/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "cma";
-  version = "4.4.0";
+  version = "4.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CMA-ES";
     repo = "pycma";
     tag = "r${version}";
-    hash = "sha256-2uCn5CZma9RLK8zaaPhiQCqnK+2dWgLNr5+Ck2cV6vI=";
+    hash = "sha256-06QPs2hbrIbrPRWidlZYf0jcMGdcDYfg89Ad+4IX/Co=";
   };
 
   # setuptools.errors.PackageDiscoveryError:
