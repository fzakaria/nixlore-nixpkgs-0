From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hypothesis: 6.156.1 -> 6.168.1
Date: Wed, 23 Sep 2026 22:08:25 +0000
Message-ID: <566336.patch.11ef4a1f3343@nixpkgs.nixlore.dev>
In-Reply-To: <566336@nixpkgs.nixlore.dev>
References: <566336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566336/commits/11ef4a1f3343a33dbbc8cf5abf1a2d4aebc0983b
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/hypothesis/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
index 6556709611a4..c94b4c916df1 100644
--- a/pkgs/development/python-modules/hypothesis/default.nix
+++ b/pkgs/development/python-modules/hypothesis/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hypothesis";
-  version = "6.156.1";
+  version = "6.168.1";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "HypothesisWorks";
     repo = "hypothesis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Z3LffzA+tsJtvXebTayfRZo32b0LcU2RFDS6bAdCDqU=";
+    hash = "sha256-cTwSfuEDzUJIZgBCrnq3kHpi1IFBJpHl9uoMq+5pUxI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/hypothesis";
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-WEuCK1jpemnNpO+UxsfpdAkFLSM0v2WRjZr3qmSLBJI=";
+    hash = "sha256-oYVv711H7B5jjtDiAMZUUOwi1VEszvC0qAGfaSJnO/g=";
   };
 
   # I tried to package sphinx-selective-exclude, but it throws
