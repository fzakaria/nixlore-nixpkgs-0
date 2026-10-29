From: "George Huebner" <george@feyor.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] b4: 0.15.2 -> 0.16.0
Date: Thu, 29 Oct 2026 09:19:57 +0000
Message-ID: <580432.patch.0d1137153662@nixpkgs.nixlore.dev>
In-Reply-To: <580432@nixpkgs.nixlore.dev>
References: <580432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580432/commits/0d1137153662bbbf67e4a968f05bf20aacb9cbd8
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/b4/b4/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/b4/b4/package.nix b/pkgs/by-name/b4/b4/package.nix
index 74d0441c3786..c9e1bcbfdd7a 100644
--- a/pkgs/by-name/b4/b4/package.nix
+++ b/pkgs/by-name/b4/b4/package.nix
@@ -8,12 +8,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "b4";
-  version = "0.15.2";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uBXyrtIohxjP4qFMdkIaALxPCRjqMrRd0WRcmZ/dpp0=";
+    hash = "sha256-BxgjoekEUIpv2ar4zC+akml+HfonAAC00RMAFbVvQTc=";
   };
 
   # tests make dns requests and fails
@@ -30,6 +30,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     patatt
     git-filter-repo
     textual
+    pygit2
+    ezgb
+    liblore
   ];
 
   passthru = {
