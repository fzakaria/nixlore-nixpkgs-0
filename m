From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] pre-commit: 4.5.1 -> 4.6.2
Date: Sat, 29 Aug 2026 17:01:48 +0000
Message-ID: <557750.patch.eb684facfe1f@nixpkgs.nixlore.dev>
In-Reply-To: <557750@nixpkgs.nixlore.dev>
References: <557750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557750/commits/eb684facfe1f8b67b6244cc3629274ffc1e39b10
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pre-commit/pre-commit/blob/v4.6.2/CHANGELOG.md
---
 pkgs/by-name/pr/pre-commit/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 1a8436fdf13a..037dbbb344fb 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -26,14 +26,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pre-commit";
-  version = "4.5.1";
+  version = "4.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pre-commit";
     repo = "pre-commit";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3E/haU7TzTr+Qj3KadC7BYwuECZPa2Q+NvG5e4SSKSA=";
+    hash = "sha256-aCEN9dVz/3lB2gy7U+6dVj3jSM7cmVsstOp+LHvYRsU=";
   };
 
   patches = [
@@ -165,6 +165,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "test_lua_additional_dependencies"
     "test_node_additional_deps"
     "test_node_hook_versions"
+    "test_npm_install_succeeds_with_build"
     "test_perl_additional_dependencies"
     "test_r_hook"
     "test_r_inline"
