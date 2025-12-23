From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fmpy: 0.3.26 -> 0.3.27
Date: Tue, 23 Dec 2025 07:56:43 +0000
Message-ID: <473516.patch.5166a1692d39@nixpkgs.nixlore.dev>
In-Reply-To: <473516@nixpkgs.nixlore.dev>
References: <473516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473516/commits/5166a1692d39b554d4b91e17e91c1b4ec77e6cbf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fmpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/fmpy/default.nix b/pkgs/development/python-modules/fmpy/default.nix
index e7e77cf891d3..7db322c17c39 100644
--- a/pkgs/development/python-modules/fmpy/default.nix
+++ b/pkgs/development/python-modules/fmpy/default.nix
@@ -41,7 +41,7 @@
 }:
 buildPythonPackage rec {
   pname = "fmpy";
-  version = "0.3.26";
+  version = "0.3.27";
   pyproject = true;
 
   # Bumping version? Make sure to look through the commit history for
@@ -51,7 +51,7 @@ buildPythonPackage rec {
     repo = "FMPy";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-NAaROHrZ8OPmj/3lWFk9hNrrlqsDbscGdDn6G7xfFeQ=";
+    hash = "sha256-Sx3lHiEMPESbUN8LIb4o0J7t/ZPavsyfh1QJJpocNaA=";
   };
 
   patches = [
