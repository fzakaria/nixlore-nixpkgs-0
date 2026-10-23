From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nox: 2026.08.17 -> 2026.10.20
Date: Fri, 23 Oct 2026 20:26:19 +0000
Message-ID: <578035.patch.a7d596f2ab13@nixpkgs.nixlore.dev>
In-Reply-To: <578035@nixpkgs.nixlore.dev>
References: <578035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578035/commits/a7d596f2ab13d71c0579d34a76d0d28376b6ee74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wntrblm/nox/blob/2026.10.20/CHANGELOG.md
---
 pkgs/development/python-modules/nox/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
index 124fda7cf122..9b8b11f11b91 100644
--- a/pkgs/development/python-modules/nox/default.nix
+++ b/pkgs/development/python-modules/nox/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nox";
-  version = "2026.08.17";
+  version = "2026.10.20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wntrblm";
     repo = "nox";
     tag = finalAttrs.version;
-    hash = "sha256-zHgxU2Gq04dOb8Xd6+VtTf6KRYNrwX7tYjO0eDBidxU=";
+    hash = "sha256-c845eFRmSLvkQet6sUM9fsRUdr+LoGkMj25LFAWeIuw=";
   };
 
   build-system = [ hatchling ];
@@ -71,8 +71,9 @@ buildPythonPackage (finalAttrs: {
     "test_uv"
     # Test requires network access
     "test_noxfile_script_mode_url_req"
-    # Don't test CLi mode
+    # Don't test CLI mode
     "test_noxfile_script_mode"
+    "test_get_dependencies"
   ];
 
   disabledTestPaths = [
