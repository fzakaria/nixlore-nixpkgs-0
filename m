From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymssql: 2.3.13 -> 2.4.7
Date: Tue, 01 Sep 2026 23:39:00 +0000
Message-ID: <558941.patch.83abd2caee68@nixpkgs.nixlore.dev>
In-Reply-To: <558941@nixpkgs.nixlore.dev>
References: <558941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558941/commits/83abd2caee688200ad772f357f2fe9ad5bc431a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pymssql/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymssql/default.nix b/pkgs/development/python-modules/pymssql/default.nix
index 903ed6c66b65..74d492f9a712 100644
--- a/pkgs/development/python-modules/pymssql/default.nix
+++ b/pkgs/development/python-modules/pymssql/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymssql";
-  version = "2.3.13";
+  version = "2.4.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymssql";
     repo = "pymssql";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UOb1gULAg5mNPiOiqcGpZ0Ux3f2Kz204gQ3Xn8fJFfA=";
+    hash = "sha256-7Q0+SWIaUO9QiFEcZGqd322++k+GfVANend+WRzwidw=";
   };
 
   postPatch = ''
