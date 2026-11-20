From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nibabel: 5.4.2 -> 5.5.0
Date: Fri, 20 Nov 2026 10:40:12 +0000
Message-ID: <590804.patch.62a39db25b90@nixpkgs.nixlore.dev>
In-Reply-To: <590804@nixpkgs.nixlore.dev>
References: <590804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590804/commits/62a39db25b900786f6c816632acd251e62a4961a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nibabel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index ae8c93a4d742..8125696c8b92 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -33,14 +33,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nibabel";
-  version = "5.4.2";
+  version = "5.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nipy";
     repo = "nibabel";
     tag = finalAttrs.version;
-    hash = "sha256-QzkmSI0JGdIXLc3XSPZrGrBYSq98tLFrozNNopR/ytg=";
+    hash = "sha256-GxlsgEz7Wohn4y5I4HbZBzg65pUB028G7CxJbMGAYR8=";
   };
 
   build-system = [
