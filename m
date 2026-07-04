From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.quack-kernels: 0.5.3 -> 0.6.5
Date: Sat, 04 Jul 2026 13:25:13 +0000
Message-ID: <538374.patch.d7bd04aa6b75@nixpkgs.nixlore.dev>
In-Reply-To: <538374@nixpkgs.nixlore.dev>
References: <538374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538374/commits/d7bd04aa6b75e766860c1e38d4b666c05d36196a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/quack/compare/v0.5.3...v0.6.5

Changelog: https://github.com/Dao-AILab/quack/releases/tag/v0.6.5
---
 pkgs/development/python-modules/quack-kernels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quack-kernels/default.nix b/pkgs/development/python-modules/quack-kernels/default.nix
index 30a01bb0bec2..95cf984598f6 100644
--- a/pkgs/development/python-modules/quack-kernels/default.nix
+++ b/pkgs/development/python-modules/quack-kernels/default.nix
@@ -21,7 +21,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "quack-kernels";
-  version = "0.5.3";
+  version = "0.6.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Dao-AILab";
     repo = "quack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L6kReIaCTVxJPYkkYn5aCXCChAsaxn/ikcBHTHzDmgs=";
+    hash = "sha256-5wk0P8GJj+fFPiCbpZJeFeDOqdKoq8vy543bSTOh1W8=";
   };
 
   build-system = [
