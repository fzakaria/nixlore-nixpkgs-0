From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.confection: 1.3.3 -> 1.3.4
Date: Mon, 26 Oct 2026 23:57:45 +0000
Message-ID: <579443.patch.1dc6a90c1bb8@nixpkgs.nixlore.dev>
In-Reply-To: <579443@nixpkgs.nixlore.dev>
References: <579443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579443/commits/1dc6a90c1bb801009ada2f4a53065b83467f8bac
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/explosion/confection/compare/release-v1.3.3...release-v1.3.4

Changelog: https://github.com/explosion/confection/releases/tag/1.3.4
---
 pkgs/development/python-modules/confection/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/confection/default.nix b/pkgs/development/python-modules/confection/default.nix
index 7e949df82b28..4d6946cececc 100644
--- a/pkgs/development/python-modules/confection/default.nix
+++ b/pkgs/development/python-modules/confection/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "confection";
-  version = "1.3.3";
+  version = "1.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "confection";
     tag = "release-v${finalAttrs.version}";
-    hash = "sha256-64QwxK0Rl67n5vb/CuRJw/42A/SE9/Q5gtqITggYqhg=";
+    hash = "sha256-waS33A1bmBzWTONRcW0/BOjy8PHg9EQcQWlRNkB5fSg=";
   };
 
   build-system = [
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Library that offers a configuration system";
     homepage = "https://github.com/explosion/confection";
-    changelog = "https://github.com/explosion/confection/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/explosion/confection/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
