From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-lsp-ruff: 2.3.2 -> 2.3.3
Date: Mon, 17 Aug 2026 11:20:40 +0000
Message-ID: <553624.patch.abc96f36c830@nixpkgs.nixlore.dev>
In-Reply-To: <553624@nixpkgs.nixlore.dev>
References: <553624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553624/commits/abc96f36c83031a0a3947451546b2e9b41261808
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-lsp/python-lsp-ruff/compare/v2.3.2...v2.3.3

Changelog: https://github.com/python-lsp/python-lsp-ruff/releases/tag/v2.3.3
---
 pkgs/development/python-modules/python-lsp-ruff/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-lsp-ruff/default.nix b/pkgs/development/python-modules/python-lsp-ruff/default.nix
index ee5bbb8d4890..5d02bebc4a1c 100644
--- a/pkgs/development/python-modules/python-lsp-ruff/default.nix
+++ b/pkgs/development/python-modules/python-lsp-ruff/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-lsp-ruff";
-  version = "2.3.2";
+  version = "2.3.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "python-lsp";
     repo = "python-lsp-ruff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dTQw1j7nkwc2Usy1TzziBgMl5UmLJU/6JWt7P3qAzL8=";
+    hash = "sha256-KRA/yDZaDtxNV8X9nOGfE+H1EyNYtRwNzsRmIqJASmU=";
   };
 
   postPatch =
