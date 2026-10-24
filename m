From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.ua-generator: 2.1.6 -> 2.1.7
Date: Sat, 24 Oct 2026 19:52:58 +0000
Message-ID: <578475.patch.954204abf969@nixpkgs.nixlore.dev>
In-Reply-To: <578475@nixpkgs.nixlore.dev>
References: <578475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578475/commits/954204abf969b4bb9b0a9da3556ae2a73b26442d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iamdual/ua-generator/compare/2.1.6...2.1.7

Changelog: https://github.com/iamdual/ua-generator/releases/tag/2.1.7
---
 pkgs/development/python-modules/ua-generator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ua-generator/default.nix b/pkgs/development/python-modules/ua-generator/default.nix
index ebe0fc43bbc6..f56212a4d196 100644
--- a/pkgs/development/python-modules/ua-generator/default.nix
+++ b/pkgs/development/python-modules/ua-generator/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ua-generator";
-  version = "2.1.6";
+  version = "2.1.7";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "iamdual";
     repo = "ua-generator";
     tag = finalAttrs.version;
-    hash = "sha256-hH+6CIYdt/dI99JgjRPF/jiyFuGwt6F/6gSeD0IXqaU=";
+    hash = "sha256-IOuNskx5R+sQXct04yDFw36DSADHze4sYoBlSIVhU+k=";
   };
 
   build-system = [ setuptools ];
