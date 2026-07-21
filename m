From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlark: 0.5.0 -> 0.6.0
Date: Tue, 21 Jul 2026 00:45:55 +0000
Message-ID: <544023.patch.8cbe06fa8fdb@nixpkgs.nixlore.dev>
In-Reply-To: <544023@nixpkgs.nixlore.dev>
References: <544023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544023/commits/8cbe06fa8fdb387bb54054721209786bb450919e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/starlark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlark/default.nix b/pkgs/development/python-modules/starlark/default.nix
index 3762afeb60a8..d893d833468b 100644
--- a/pkgs/development/python-modules/starlark/default.nix
+++ b/pkgs/development/python-modules/starlark/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "starlark";
-  version = "0.5.0";
+  version = "0.6.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "dbohdan";
     repo = "starlark-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J3QgztBmoJBJ8VGl+w7Ybwyuehw8ZEEy6oHIn91tVAY=";
+    hash = "sha256-qoJ/V2ZuRFqNZ0HiTQR9ZA6pOI5hGADA0vI/l5qhgsk=";
   };
 
   build-system = [
