From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pygltflib: 1.16.2 -> 1.16.5
Date: Fri, 29 Aug 2025 14:03:52 +0000
Message-ID: <438275.patch.f652310e55e2@nixpkgs.nixlore.dev>
In-Reply-To: <438275@nixpkgs.nixlore.dev>
References: <438275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438275/commits/f652310e55e2ebfdaf61520ffd0bf9bcde49a513
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygltflib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygltflib/default.nix b/pkgs/development/python-modules/pygltflib/default.nix
index 6e6aefe3bdf8..42bb8a9d9ed7 100644
--- a/pkgs/development/python-modules/pygltflib/default.nix
+++ b/pkgs/development/python-modules/pygltflib/default.nix
@@ -21,7 +21,7 @@ in
 
 buildPythonPackage rec {
   pname = "pygltflib";
-  version = "1.16.2";
+  version = "1.16.5";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "dodgyville";
     repo = "pygltflib";
     tag = "v${version}";
-    hash = "sha256-rUAg05M5biVsdG2yEH0Olng/0jH1R/Jo5/+j4ToKkTI=";
+    hash = "sha256-3XfOlL+l0isMFv71+uY/PBHCwND54qACoCVYntfCot4=";
   };
 
   nativeBuildInputs = [ setuptools ];
