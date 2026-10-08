From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.griffelib: 2.3.0 -> 2.3.2
Date: Thu, 08 Oct 2026 19:51:50 +0000
Message-ID: <571848.patch.571d3e51e2df@nixpkgs.nixlore.dev>
In-Reply-To: <571848@nixpkgs.nixlore.dev>
References: <571848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571848/commits/571d3e51e2dff39f1cf8636a7e4f8cf5282e452a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/griffelib/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/griffelib/default.nix b/pkgs/development/python-modules/griffelib/default.nix
index dc4fbd0addbd..5db42a5f7034 100644
--- a/pkgs/development/python-modules/griffelib/default.nix
+++ b/pkgs/development/python-modules/griffelib/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "griffelib";
-  version = "2.3.0";
+  version = "2.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mkdocstrings";
     repo = "griffe";
     tag = finalAttrs.version;
-    hash = "sha256-Rcp2bppNk8QUe/WbhmsCNfYmKjJrJINlU/zhuAom758=";
+    hash = "sha256-3W+vZbAMfUafeAqhldF06fb+vEcTN+ss3o0ix3PNww4=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/packages/griffelib";
