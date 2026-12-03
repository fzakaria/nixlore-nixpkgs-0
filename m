From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.pysml: 0.1.8 -> 0.1.10
Date: Thu, 03 Dec 2026 01:25:50 +0000
Message-ID: <596878.patch.9b5e4dbe4fe2@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/9b5e4dbe4fe21951324a9b0eea7b287219c357ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://codeberg.org/obi/pysml/compare/0.1.8...0.1.10
---
 pkgs/development/python-modules/pysml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysml/default.nix b/pkgs/development/python-modules/pysml/default.nix
index c563f28ec314..a591a0e36bec 100644
--- a/pkgs/development/python-modules/pysml/default.nix
+++ b/pkgs/development/python-modules/pysml/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysml";
-  version = "0.1.8";
+  version = "0.1.10";
   pyproject = true;
 
   src = fetchFromCodeberg {
     owner = "obi";
     repo = "pysml";
     tag = finalAttrs.version;
-    hash = "sha256-EdFpRQar5C40GCficd+JH/hcumn9YOdkviONG39HdlE=";
+    hash = "sha256-dg2y+zWmp/O0aCW8AHaM5iHa42Zrk4Vrl1o2mrY3pMo=";
   };
 
   build-system = [ poetry-core ];
