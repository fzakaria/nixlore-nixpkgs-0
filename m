From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-generator: 2.1.7 -> 2.1.8
Date: Mon, 09 Nov 2026 09:36:02 +0000
Message-ID: <585340.patch.4bd352edb38c@nixpkgs.nixlore.dev>
In-Reply-To: <585340@nixpkgs.nixlore.dev>
References: <585340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585340/commits/4bd352edb38c20dcc29fc691ff4727e182a28956
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamdual/ua-generator/compare/2.1.7...2.1.8

Changelog: https://github.com/iamdual/ua-generator/releases/tag/2.1.8
---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index 0afd9b7828e4..5e1789267933 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.7";
+  version = "2.1.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-IOuNskx5R+sQXct04yDFw36DSADHze4sYoBlSIVhU+k=";
+    hash = "sha256-dFhaQboiJmri3B5cIuX0fxIiFR1MtoOIeACLlazILWc=";
   };
 
   build-system = [ setuptools ];
