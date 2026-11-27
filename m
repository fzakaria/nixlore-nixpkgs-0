From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psptool: 3.7 -> 3.8
Date: Fri, 27 Nov 2026 05:46:16 +0000
Message-ID: <593977.patch.016723500fc4@nixpkgs.nixlore.dev>
In-Reply-To: <593977@nixpkgs.nixlore.dev>
References: <593977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593977/commits/016723500fc49b06811dacb794e32419b307e0dc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7ae78f92d3875d30a5e37441b1a1410a2c4bddc2)
---
 pkgs/development/python-modules/psptool/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psptool/default.nix b/pkgs/development/python-modules/psptool/default.nix
index fd41245d1418..889dd6d6333a 100644
--- a/pkgs/development/python-modules/psptool/default.nix
+++ b/pkgs/development/python-modules/psptool/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "psptool";
-  version = "3.7";
+  version = "3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PSPReverse";
     repo = "PSPTool";
     tag = finalAttrs.version;
-    hash = "sha256-S5pBgaHlepyq0xqwO+LSBqbihN9DSnyxEhrkPaL4BDE=";
+    hash = "sha256-Lw1YZ6gjq9fPRo4btjcJaa3yC8/LSmjvmpXiw29m1as=";
   };
 
   build-system = [
