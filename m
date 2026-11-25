From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisp: 1.6.1 -> 1.7.0
Date: Wed, 25 Nov 2026 21:37:21 +0000
Message-ID: <593307.patch.a5748109397b@nixpkgs.nixlore.dev>
In-Reply-To: <593307@nixpkgs.nixlore.dev>
References: <593307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593307/commits/a5748109397bcc0a775531cabe0ad7632dfa3d88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
index e2aedcf2766e..f8223110d4c6 100644
--- a/pkgs/by-name/wh/whisp/package.nix
+++ b/pkgs/by-name/wh/whisp/package.nix
@@ -15,7 +15,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whisp";
-  version = "1.6.1";
+  version = "1.7.0";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tanaybhomia";
     repo = "whisp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z9RAS+KlvCrDIQhbjmHSKDI0LRmkuMMsky3w3Jdozrs=";
+    hash = "sha256-qe/ISrGtQv0hfm5UBKKe5GtmPW52LkdDuuFSh41CTbc=";
   };
 
   nativeBuildInputs = [
