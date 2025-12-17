From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] pre-commit: skip another test that hits the network
Date: Wed, 17 Dec 2025 08:34:36 +0000
Message-ID: <471587.patch.a49e7352c737@nixpkgs.nixlore.dev>
In-Reply-To: <471587@nixpkgs.nixlore.dev>
References: <471587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471587/commits/a49e7352c7379be028777fa4155548250a462e0f
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pre-commit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/pre-commit/package.nix b/pkgs/by-name/pr/pre-commit/package.nix
index 93b85dbf7be8..e4a8c21fe4fe 100644
--- a/pkgs/by-name/pr/pre-commit/package.nix
+++ b/pkgs/by-name/pr/pre-commit/package.nix
@@ -184,6 +184,7 @@ python3Packages.buildPythonApplication rec {
     "test_invalidated_virtualenv"
     "test_language_versioned_python_hook"
     "test_local_python_repo"
+    "test_local_repo_with_other_artifacts"
     "test_python_hook_weird_setup_cfg"
     "test_really_long_file_paths"
     "test_reinstall"
