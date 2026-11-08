From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-regex: 2026.9.29.20261017 -> 2026.11.7.20261108
Date: Sun, 08 Nov 2026 21:04:44 +0000
Message-ID: <585112.patch.0e5cab30ce51@nixpkgs.nixlore.dev>
In-Reply-To: <585112@nixpkgs.nixlore.dev>
References: <585112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585112/commits/0e5cab30ce5115091fb79c13284e9b5a48b6aa96
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-regex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-regex/default.nix b/pkgs/development/python-modules/types-regex/default.nix
index 214d7a953fb3..6a83adede1d2 100644
--- a/pkgs/development/python-modules/types-regex/default.nix
+++ b/pkgs/development/python-modules/types-regex/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "types-regex";
-  version = "2026.9.29.20261017";
+  version = "2026.11.7.20261108";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_regex";
     inherit (finalAttrs) version;
-    hash = "sha256-HrDSH3czHg+HJo7rGnXErIAlZlohHG4ui6CEUEscKZ8=";
+    hash = "sha256-Zg4C4mj11LYc/rIyGnvKE5aLRvUCUH8CGruFyIeyf6k=";
   };
 
   build-system = [ setuptools ];
