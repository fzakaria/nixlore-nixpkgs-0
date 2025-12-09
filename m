From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.py-deprecate: 0.4.0 -> 0.7.0
Date: Tue, 09 Dec 2025 18:11:43 +0000
Message-ID: <469364.patch.4928dc2e67a1@nixpkgs.nixlore.dev>
In-Reply-To: <469364@nixpkgs.nixlore.dev>
References: <469364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469364/commits/4928dc2e67a1a02f33412ae414ea2b96ea7697bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py-deprecate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-deprecate/default.nix b/pkgs/development/python-modules/py-deprecate/default.nix
index e9fd672de125..ada770119d57 100644
--- a/pkgs/development/python-modules/py-deprecate/default.nix
+++ b/pkgs/development/python-modules/py-deprecate/default.nix
@@ -8,7 +8,7 @@
 
 let
   pname = "py-deprecate";
-  version = "0.4.0";
+  version = "0.7.0";
 in
 buildPythonPackage {
   inherit pname version;
@@ -18,7 +18,7 @@ buildPythonPackage {
     owner = "Borda";
     repo = "pyDeprecate";
     tag = "v${version}";
-    hash = "sha256-Rc/5Y3myEUjbXRr2uE+1iaIrCZK+eeKXy05+C75sn3g=";
+    hash = "sha256-agJTANU3WhmAxj8EjeewHtvPxF9Fr0cRHNTMZBtDFQA=";
   };
 
   nativeCheckInputs = [
