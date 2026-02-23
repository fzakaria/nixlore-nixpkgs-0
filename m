From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.h3: 4.4.1 -> 4.4.2
Date: Mon, 23 Feb 2026 16:51:37 +0000
Message-ID: <493392.patch.b4ab47cf3411@nixpkgs.nixlore.dev>
In-Reply-To: <493392@nixpkgs.nixlore.dev>
References: <493392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493392/commits/b4ab47cf34117854e4b0370bff441c9aff3b0b02
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uber/h3-py/compare/refs/tags/v4.4.1...refs/tags/v4.4.2
https://github.com/uber/h3-py/blob/refs/tags/v4.4.2/CHANGELOG.md
---
 pkgs/development/python-modules/h3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/h3/default.nix b/pkgs/development/python-modules/h3/default.nix
index e272aac30b9f..a7655bc2ae8e 100644
--- a/pkgs/development/python-modules/h3/default.nix
+++ b/pkgs/development/python-modules/h3/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "h3";
-  version = "4.4.1";
+  version = "4.4.2";
   pyproject = true;
 
   # pypi version does not include tests
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "uber";
     repo = "h3-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ugYx8FJUxfrJHfzRxyjaOlG/Z0KhKglRHTgKKBHzUGQ=";
+    hash = "sha256-+2cf/m+8BEEjNgIyuYmLDD7wsmc3Bg8QXaIjC0Px+Qk=";
   };
 
   dontConfigure = true;
