From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.llvmlite: 0.48.0 -> 0.49.0
Date: Thu, 03 Sep 2026 01:30:00 +0000
Message-ID: <559349.patch.7cc2e60e9318@nixpkgs.nixlore.dev>
In-Reply-To: <559349@nixpkgs.nixlore.dev>
References: <559349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559349/commits/7cc2e60e93180f3795ea25c2d2daf013db7350ad
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed for numba-67

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/llvmlite/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llvmlite/default.nix b/pkgs/development/python-modules/llvmlite/default.nix
index cf6f99de27c4..783815b2b3e2 100644
--- a/pkgs/development/python-modules/llvmlite/default.nix
+++ b/pkgs/development/python-modules/llvmlite/default.nix
@@ -24,7 +24,7 @@ in
 
 buildPythonPackage rec {
   pname = "llvmlite";
-  version = "0.48.0";
+  version = "0.49.0";
   pyproject = true;
 
   disabled = isPyPy;
@@ -33,7 +33,7 @@ buildPythonPackage rec {
     owner = "numba";
     repo = "llvmlite";
     tag = "v${version}";
-    hash = "sha256-qFly3Thx0jkCHy6r8+VWuGROUj910oHBEQFMZlAX1aw=";
+    hash = "sha256-AUte9llrcPl2z4ipkZ3PGeryDveZ9vj5oaBQtzGaT+w=";
   };
 
   build-system = [ setuptools ];
