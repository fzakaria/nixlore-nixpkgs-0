From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.mlx-lm: 0.31.1 -> 0.31.2
Date: Tue, 07 Apr 2026 22:35:23 +0000
Message-ID: <507750.patch.1f6c203c6eac@nixpkgs.nixlore.dev>
In-Reply-To: <507750@nixpkgs.nixlore.dev>
References: <507750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507750/commits/1f6c203c6eac0e0cc9aadf7227a55a6453bfcb6b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ml-explore/mlx-lm/compare/v0.31.1...v0.31.2

Changelog: https://github.com/ml-explore/mlx-lm/releases/tag/v0.31.2
---
 pkgs/development/python-modules/mlx-lm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index d86518623c1f..cff7c736fa53 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mlx-lm";
-  version = "0.31.1";
+  version = "0.31.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ml-explore";
     repo = "mlx-lm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5KGXLpzGEmyay6HvEM8qOe5zUmFRo1VbZKzOQvfr7Sk=";
+    hash = "sha256-Ujt0KMs4dzIlbg7cg72TudAvlwJ4uWEG5Lx7+5j8cOU=";
   };
 
   build-system = [
