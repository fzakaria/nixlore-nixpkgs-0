From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gpytorch: 1.14.2 -> 1.14.3
Date: Thu, 18 Dec 2025 17:46:09 +0000
Message-ID: <472120.patch.ab0b2ce0ae58@nixpkgs.nixlore.dev>
In-Reply-To: <472120@nixpkgs.nixlore.dev>
References: <472120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472120/commits/ab0b2ce0ae58c6e71182481b1f8a22c1ccb31790
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cornellius-gp/gpytorch/compare/v1.14.2...v1.14.3

Changelog: https://github.com/cornellius-gp/gpytorch/releases/tag/v1.14.3
---
 pkgs/development/python-modules/gpytorch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gpytorch/default.nix b/pkgs/development/python-modules/gpytorch/default.nix
index e6ac8ecadd65..ade2b946f32b 100644
--- a/pkgs/development/python-modules/gpytorch/default.nix
+++ b/pkgs/development/python-modules/gpytorch/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "gpytorch";
-  version = "1.14.2";
+  version = "1.14.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cornellius-gp";
     repo = "gpytorch";
     tag = "v${version}";
-    hash = "sha256-yDIGiA7q4e6T7SdnO+ALcc3ezmJK964T5Nn48+NGJV8=";
+    hash = "sha256-AuWVNAduh2y/sLIJAXg/9YgpFa21d1sbRHlcdG5cpJ8=";
   };
 
   build-system = [
