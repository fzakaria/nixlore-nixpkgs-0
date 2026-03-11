From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uhooapi: 1.2.7 -> 1.2.8
Date: Wed, 11 Mar 2026 06:57:37 +0000
Message-ID: <498746.patch.b36b76c76e43@nixpkgs.nixlore.dev>
In-Reply-To: <498746@nixpkgs.nixlore.dev>
References: <498746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498746/commits/b36b76c76e43a212fb86af30af709c318c4c2d44
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uhooapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uhooapi/default.nix b/pkgs/development/python-modules/uhooapi/default.nix
index a6598f54644a..f27c77e646da 100644
--- a/pkgs/development/python-modules/uhooapi/default.nix
+++ b/pkgs/development/python-modules/uhooapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uhooapi";
-  version = "1.2.7";
+  version = "1.2.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "getuhoo";
     repo = "uhooapi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3t9c4KomP5aQlU80AeQ5FK7XtgLWs7PdeDIwscf+k3g=";
+    hash = "sha256-SsnRHG9ePbcmaGULlXIemfbLaEUo+8x+tBZam/MBWnU=";
   };
 
   build-system = [ setuptools ];
