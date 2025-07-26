From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ansible-core: 2.18.7 -> 2.19.0
Date: Sat, 26 Jul 2025 18:46:38 +0000
Message-ID: <428656.patch.23f9ff2436e1@nixpkgs.nixlore.dev>
In-Reply-To: <428656@nixpkgs.nixlore.dev>
References: <428656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428656/commits/23f9ff2436e16261c7e73aa430f8ec0984d721e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ansible/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 2b635f5160b0..38436651ac86 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -32,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "ansible-core";
-  version = "2.18.7";
+  version = "2.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -40,7 +40,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     pname = "ansible_core";
     inherit version;
-    hash = "sha256-GhKb+fzV3KKxfoPOdxR+4vvDxRpJWJcBUol8xbbQquc=";
+    hash = "sha256-ykcwg3/dUMj4qy+hfATESNdMWifz1b5+YC2eP+uUMLw=";
   };
 
   # ansible_connection is already wrapped, so don't pass it through
