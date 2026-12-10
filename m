From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tensordict: 0.15.6 -> 0.15.7
Date: Thu, 10 Dec 2026 16:27:30 +0000
Message-ID: <600403.patch.aac9b3ece076@nixpkgs.nixlore.dev>
In-Reply-To: <600403@nixpkgs.nixlore.dev>
References: <600403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600403/commits/aac9b3ece076a2fdfc1372c461c3aae75d783534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.6...v0.15.7

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.15.7
---
 pkgs/development/python-modules/tensordict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 5711bcbc279c..06767411cc99 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.6";
+  version = "0.15.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Ss9O3gYBh++dw6SGDdQaunkxmIGlnQ1rW1Pmd+ajSs=";
+    hash = "sha256-btMoRcELxGwLCpYn1VFlSx1mitvQxUiOf5YFqlfsoyo=";
   };
 
   build-system = [
