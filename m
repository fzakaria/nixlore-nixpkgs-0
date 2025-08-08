From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx-lm: 0.26.0 -> 0.26.3
Date: Fri, 08 Aug 2025 15:34:07 +0000
Message-ID: <432032.patch.448a5d124c93@nixpkgs.nixlore.dev>
In-Reply-To: <432032@nixpkgs.nixlore.dev>
References: <432032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432032/commits/448a5d124c93968aa80a9c2f957be17c0659372e
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ml-explore/mlx-lm/compare/v0.26.0...v0.26.3
---
 pkgs/development/python-modules/mlx-lm/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mlx-lm/default.nix b/pkgs/development/python-modules/mlx-lm/default.nix
index e724bb22ff16..44040dd7f0b9 100644
--- a/pkgs/development/python-modules/mlx-lm/default.nix
+++ b/pkgs/development/python-modules/mlx-lm/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "mlx-lm";
-  version = "0.26.0";
+  version = "0.26.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ml-explore";
     repo = "mlx-lm";
     tag = "v${version}";
-    hash = "sha256-J69XIqsjQ4sQqhx+EkjKcVXVlQ4A4PGJvICSiCfoSOA=";
+    hash = "sha256-O4wW7wvIqSeBv01LoUCHm0/CgcRc5RfFHjvwyccp6UM=";
   };
 
   build-system = [
@@ -68,6 +68,7 @@ buildPythonPackage rec {
   meta = {
     description = "Run LLMs with MLX";
     homepage = "https://github.com/ml-explore/mlx-lm";
+    changelog = "https://github.com/ml-explore/mlx-lm/releases/tag/v${version}";
     license = lib.licenses.mit;
     platforms = [
       "aarch64-darwin"
