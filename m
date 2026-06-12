From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.arviz-plots: 1.1.0 -> 1.2.0
Date: Fri, 12 Jun 2026 21:33:30 +0000
Message-ID: <531161.patch.b0690d3a4e5b@nixpkgs.nixlore.dev>
In-Reply-To: <531161@nixpkgs.nixlore.dev>
References: <531161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531161/commits/b0690d3a4e5bc90e8a9a2acb2318fbf3300f3b1b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arviz-devs/arviz-plots/compare/v1.1.0...v1.2.0

Changelog: https://github.com/arviz-devs/arviz-plots/blob/v1.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/arviz-plots/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/arviz-plots/default.nix b/pkgs/development/python-modules/arviz-plots/default.nix
index 5e7a4a87e052..124dfb4ae34e 100644
--- a/pkgs/development/python-modules/arviz-plots/default.nix
+++ b/pkgs/development/python-modules/arviz-plots/default.nix
@@ -41,7 +41,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "arviz-plots";
-  version = "1.1.0";
+  version = "1.2.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
     owner = "arviz-devs";
     repo = "arviz-plots";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ti1wD/aPNCk59wkad+xkvIKTB2Wkupovlo0Hg0YqK1o=";
+    hash = "sha256-C08HLWnCixreeMj5imN7iOnYgYUZZ3+XG0lPExL4O1c=";
   };
 
   build-system = [
