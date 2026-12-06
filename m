From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] whisp: 1.7.0 -> 1.8.0
Date: Sun, 06 Dec 2026 17:29:08 +0000
Message-ID: <598381.patch.d3f7e1a3b42d@nixpkgs.nixlore.dev>
In-Reply-To: <598381@nixpkgs.nixlore.dev>
References: <598381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598381/commits/d3f7e1a3b42d01b05b90b0037a08d0a4bd98a505
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wh/whisp/package.nix b/pkgs/by-name/wh/whisp/package.nix
index f8223110d4c6..659849ee2707 100644
--- a/pkgs/by-name/wh/whisp/package.nix
+++ b/pkgs/by-name/wh/whisp/package.nix
@@ -15,7 +15,7 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "whisp";
-  version = "1.7.0";
+  version = "1.8.0";
 
   pyproject = false;
 
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "tanaybhomia";
     repo = "whisp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qe/ISrGtQv0hfm5UBKKe5GtmPW52LkdDuuFSh41CTbc=";
+    hash = "sha256-HZ0dG0jZqu+Q2xBp/F2I/LfCzzgIOrwPjSQROpDZn00=";
   };
 
   nativeBuildInputs = [
