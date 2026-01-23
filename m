From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.modelscope: 1.33.0 -> 1.34.0
Date: Fri, 23 Jan 2026 19:28:01 +0000
Message-ID: <483149.patch.51bf9bb33b5a@nixpkgs.nixlore.dev>
In-Reply-To: <483149@nixpkgs.nixlore.dev>
References: <483149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483149/commits/51bf9bb33b5a54c258160b28ba81035230f500dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/modelscope/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/modelscope/default.nix b/pkgs/development/python-modules/modelscope/default.nix
index ff1c4506b532..4b16aa46e833 100644
--- a/pkgs/development/python-modules/modelscope/default.nix
+++ b/pkgs/development/python-modules/modelscope/default.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "1.33.0";
+  version = "1.34.0";
 in
 buildPythonPackage {
   pname = "modelscope";
@@ -20,7 +20,7 @@ buildPythonPackage {
     owner = "modelscope";
     repo = "modelscope";
     tag = "v${version}";
-    hash = "sha256-CEaeO6oD1enGKT87anc3qSynDaN8pTC4utNoMBTvL84=";
+    hash = "sha256-Uq8qmU8ZmNRegaWHn1hlDDpRjWjgfecBvJklmhW36eM=";
   };
 
   build-system = [ setuptools ];
