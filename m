From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python313Packages.typer: 0.21.0 -> 0.21.2
Date: Mon, 16 Feb 2026 14:40:11 +0000
Message-ID: <491060.patch.84f897e53057@nixpkgs.nixlore.dev>
In-Reply-To: <491060@nixpkgs.nixlore.dev>
References: <491060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491060/commits/84f897e53057c5ccbfcad2119212d5f3dffa7632
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: fastapi/typer@0.21.0...0.21.2

Changelog: https://github.com/tiangolo/typer/releases/tag/0.21.2
---
 pkgs/development/python-modules/typer-slim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/typer-slim/default.nix b/pkgs/development/python-modules/typer-slim/default.nix
index 71bda750278c..d39dd3b45ff1 100644
--- a/pkgs/development/python-modules/typer-slim/default.nix
+++ b/pkgs/development/python-modules/typer-slim/default.nix
@@ -8,8 +8,8 @@
   pdm-backend,
 
   # dependencies
+  annotated-doc,
   click,
-  typing-extensions,
 
   # optional-dependencies
   rich,
@@ -24,14 +24,14 @@
 
 buildPythonPackage rec {
   pname = "typer-slim";
-  version = "0.21.0";
+  version = "0.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fastapi";
     repo = "typer";
     tag = version;
-    hash = "sha256-MvrwHemciLa2m0QUTZNuCLa7x63RKWFzJ5k6Ask25ZY=";
+    hash = "sha256-VvCd2Csn9v15RAQSdgayl16oQfxyDSge925jJOTbVuw=";
   };
 
   postPatch = ''
@@ -46,8 +46,8 @@ buildPythonPackage rec {
   build-system = [ pdm-backend ];
 
   dependencies = [
+    annotated-doc
     click
-    typing-extensions
   ];
 
   optional-dependencies = {
