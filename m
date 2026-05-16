From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fusesoc: 2.4.5 -> 2.4.6
Date: Sat, 16 May 2026 12:08:30 +0000
Message-ID: <520879.patch.1cdbef3061c1@nixpkgs.nixlore.dev>
In-Reply-To: <520879@nixpkgs.nixlore.dev>
References: <520879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520879/commits/1cdbef3061c1dc219cf8ee6132dd5bf8097e4547
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fusesoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fu/fusesoc/package.nix b/pkgs/by-name/fu/fusesoc/package.nix
index eae1c06c99f2..b290696587af 100644
--- a/pkgs/by-name/fu/fusesoc/package.nix
+++ b/pkgs/by-name/fu/fusesoc/package.nix
@@ -12,12 +12,12 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "fusesoc";
-  version = "2.4.5";
+  version = "2.4.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-VBjJ7wiEz441iVquLMGabtdYbK07+dtHY05x8QzdSL8=";
+    hash = "sha256-d04DFtV71CkrvX51x19cl0KSn2yOCMmYWGRv3AED8Xw=";
   };
 
   build-system = with python3Packages; [
