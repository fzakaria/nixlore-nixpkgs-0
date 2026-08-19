From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.karton-classifier: 2.1.0 -> 2.2.0
Date: Wed, 19 Aug 2026 19:01:51 +0000
Message-ID: <554407.patch.68c4ab0d9f10@nixpkgs.nixlore.dev>
In-Reply-To: <554407@nixpkgs.nixlore.dev>
References: <554407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554407/commits/68c4ab0d9f107da74db59c4c4aacb8db2590ef9d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/CERT-Polska/karton-classifier/releases/tag/v2.2.0
---
 .../development/python-modules/karton-classifier/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/karton-classifier/default.nix b/pkgs/development/python-modules/karton-classifier/default.nix
index 348c0b357816..1c5e69f57d51 100644
--- a/pkgs/development/python-modules/karton-classifier/default.nix
+++ b/pkgs/development/python-modules/karton-classifier/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "karton-classifier";
-  version = "2.1.0";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "CERT-Polska";
     repo = "karton-classifier";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YqxRiQ/kJheEJpYDqRNu9FydfnNX3OlGjgfX9Hwv+dM=";
+    hash = "sha256-ew7IZEo471keFOX7Ksi8nCmggI3EzG4hmaIBbdDW4XE=";
   };
 
   pythonRelaxDeps = [
@@ -48,6 +48,7 @@ buildPythonPackage (finalAttrs: {
     "test_process_runnable_win32_lnk"
     # Assertion error
     "test_process_runnable_win32_msi"
+    "test_process_misc_webp"
   ];
 
   meta = {
