From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysequoia: 0.1.35 -> 0.1.36
Date: Thu, 05 Nov 2026 15:36:07 +0000
Message-ID: <583664.patch.f30524f8f857@nixpkgs.nixlore.dev>
In-Reply-To: <583664@nixpkgs.nixlore.dev>
References: <583664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583664/commits/f30524f8f857ed4be9635957ac8a0933e0f9004c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysequoia/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pysequoia/default.nix b/pkgs/development/python-modules/pysequoia/default.nix
index 2564a60bd705..c5e61f75af7b 100644
--- a/pkgs/development/python-modules/pysequoia/default.nix
+++ b/pkgs/development/python-modules/pysequoia/default.nix
@@ -8,17 +8,17 @@
 
 buildPythonPackage rec {
   pname = "pysequoia";
-  version = "0.1.35";
+  version = "0.1.36";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-m2l7esurlIWnqM+hMPh/Y/jkodZU7ogwWxl+HLrhPco=";
+    hash = "sha256-Pj+NHgA87Av3tDfWn2WcPUrnhKwosFlYDvh/tW6ACdk=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-dfmNYKWjfL6WbI8UFMCM7YE6Cy9oOusPNbZNCjD8o10=";
+    hash = "sha256-u6v48wj3kqV/15zbeePuvIpZBxcUg9DU6G1Zmz5SYUU=";
   };
 
   nativeBuildInputs = [
