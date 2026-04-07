From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx-vlm: 0.4.2 -> 0.4.4
Date: Tue, 07 Apr 2026 22:35:24 +0000
Message-ID: <507750.patch.5795e6d577cc@nixpkgs.nixlore.dev>
In-Reply-To: <507750@nixpkgs.nixlore.dev>
References: <507750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507750/commits/5795e6d577cce22b374049f972d36a80fa344d8d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Blaizzy/mlx-vlm/compare/v0.4.2...v0.4.4

Changelog: https://github.com/Blaizzy/mlx-vlm/releases/tag/v0.4.4
---
 pkgs/development/python-modules/mlx-vlm/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-vlm/default.nix b/pkgs/development/python-modules/mlx-vlm/default.nix
index 9319be349917..638135822d46 100644
--- a/pkgs/development/python-modules/mlx-vlm/default.nix
+++ b/pkgs/development/python-modules/mlx-vlm/default.nix
@@ -24,18 +24,19 @@
   psutil,
   pytestCheckHook,
   rich,
+  sentencepiece,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "mlx-vlm";
-  version = "0.4.2";
+  version = "0.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Blaizzy";
     repo = "mlx-vlm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GmeMcANmztICfYR9Ca5wQfLOugOlK1mt5j3q616n6TQ=";
+    hash = "sha256-08cSwN8IkERxUaXyT9qAg9vmLw7FvU5qDygAkDsOxpU=";
   };
 
   build-system = [
@@ -63,6 +64,7 @@ buildPythonPackage (finalAttrs: {
     psutil
     pytestCheckHook
     rich
+    sentencepiece
   ];
 
   disabledTests = [
