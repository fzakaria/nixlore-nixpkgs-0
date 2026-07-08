From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.std-uritemplate: 2.0.10 -> 2.0.11
Date: Wed, 08 Jul 2026 07:04:28 +0000
Message-ID: <539486.patch.d45ebfd1ac54@nixpkgs.nixlore.dev>
In-Reply-To: <539486@nixpkgs.nixlore.dev>
References: <539486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539486/commits/d45ebfd1ac54d8bbe6508e7d1cf7aa9e1f3db27e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/std-uritemplate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/std-uritemplate/default.nix b/pkgs/development/python-modules/std-uritemplate/default.nix
index 6d537bbb6171..55d16347bf7f 100644
--- a/pkgs/development/python-modules/std-uritemplate/default.nix
+++ b/pkgs/development/python-modules/std-uritemplate/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "std-uritemplate";
-  version = "2.0.10";
+  version = "2.0.11";
   pyproject = true;
 
   src = fetchPypi {
     pname = "std_uritemplate";
     inherit version;
-    hash = "sha256-NQSKMiIXrtl2b9/+WmnwYy9zGVd6SiZSaHYc1P+jIF4=";
+    hash = "sha256-afqeUkc41RG7S5Sz4jk8oFJKrRGOVJJZxU2zZ+BdmFI=";
   };
 
   build-system = [ poetry-core ];
