From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.execnb: 0.3.4 -> 0.4.1
Date: Mon, 07 Dec 2026 14:53:53 +0000
Message-ID: <598788.patch.16f8c376b63a@nixpkgs.nixlore.dev>
In-Reply-To: <598788@nixpkgs.nixlore.dev>
References: <598788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598788/commits/16f8c376b63a42629295d4ddb7ceef5ef6fa7463
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/execnb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/execnb/default.nix b/pkgs/development/python-modules/execnb/default.nix
index b0089cbae7bb..aba59897c365 100644
--- a/pkgs/development/python-modules/execnb/default.nix
+++ b/pkgs/development/python-modules/execnb/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "execnb";
-  version = "0.3.4";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-2ttR/KDOeXYnnCKQ1/5+ZLEWrlz6nmWFly496nWZbAw=";
+    hash = "sha256-gmr5+c2sgL23jIdb80v7gMxrWdqPHdY6DjK/DQ9s9oM=";
   };
 
   pythonRelaxDeps = [ "fastcore" ];
