From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.quack-kernels: 0.5.0 -> 0.5.2
Date: Sat, 20 Jun 2026 09:52:40 +0000
Message-ID: <533564.patch.fd6176558517@nixpkgs.nixlore.dev>
In-Reply-To: <533564@nixpkgs.nixlore.dev>
References: <533564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533564/commits/fd61765585172efed1acfe9de27909450ad37eaa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Dao-AILab/quack/compare/v0.5.0...v0.5.2

Changelog: https://github.com/Dao-AILab/quack/releases/tag/v0.5.2
---
 pkgs/development/python-modules/quack-kernels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/quack-kernels/default.nix b/pkgs/development/python-modules/quack-kernels/default.nix
index b817693d6d55..d46c8a2d8140 100644
--- a/pkgs/development/python-modules/quack-kernels/default.nix
+++ b/pkgs/development/python-modules/quack-kernels/default.nix
@@ -21,7 +21,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "quack-kernels";
-  version = "0.5.0";
+  version = "0.5.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Dao-AILab";
     repo = "quack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y56jJUTn/HopOe0yNxxxwMf+abXSdzTa8+YoiHd/rFE=";
+    hash = "sha256-iIINpP6teFPQFvxwfDYLPhIOFSqw3A6Nita/FjVFiBM=";
   };
 
   build-system = [
