From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.archinfo: 9.2.154 -> 9.2.192
Date: Wed, 21 Jan 2026 22:21:20 +0000
Message-ID: <482447.patch.0dbd826a0fcf@nixpkgs.nixlore.dev>
In-Reply-To: <482447@nixpkgs.nixlore.dev>
References: <482447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482447/commits/0dbd826a0fcfa7137d3b31ea3ae3db13b0dd0be0
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/archinfo/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/archinfo/default.nix b/pkgs/development/python-modules/archinfo/default.nix
index 6a047838ef0b..18b5d214ed8d 100644
--- a/pkgs/development/python-modules/archinfo/default.nix
+++ b/pkgs/development/python-modules/archinfo/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  backports-strenum,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -10,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "archinfo";
-  version = "9.2.154";
+  version = "9.2.194";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -19,7 +18,7 @@ buildPythonPackage rec {
     owner = "angr";
     repo = "archinfo";
     tag = "v${version}";
-    hash = "sha256-Vks7Rjd8x2zeHnJPs0laH56S4b8pnR1cK82SpK+XOgE=";
+    hash = "sha256-6qjgR2i53Lvmw69oyShps7Io3sHsX+skuc3DZsv8VNw=";
   };
 
   build-system = [ setuptools ];
