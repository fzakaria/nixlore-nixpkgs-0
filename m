From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyopencl: 2026.1.4 -> 2026.1.5
Date: Wed, 11 Nov 2026 17:16:55 +0000
Message-ID: <586817.patch.976d9591bec3@nixpkgs.nixlore.dev>
In-Reply-To: <586817@nixpkgs.nixlore.dev>
References: <586817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586817/commits/976d9591bec3e3ea4ed932503c5bf464c03b31cb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyopencl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index 752b567096f8..c906c5b29bda 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyopencl";
-  version = "2026.1.4";
+  version = "2026.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
     repo = "pyopencl";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-jYonctlEmvfZoY8n5eNfh5XQdUPrZRGcKzFVUP78eUk=";
+    hash = "sha256-4OU3URzd39hGRZYA/Hw51A6rhqRbABrtVTYxlgCLhA0=";
   };
 
   postPatch = ''
