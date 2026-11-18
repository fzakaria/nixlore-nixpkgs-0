From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] udiskie: 2.7.0 -> 2.8.1
Date: Wed, 18 Nov 2026 02:27:44 +0000
Message-ID: <589730.patch.f572d1103877@nixpkgs.nixlore.dev>
In-Reply-To: <589730@nixpkgs.nixlore.dev>
References: <589730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589730/commits/f572d1103877cc25267845c6a5d32a0a5f265e05
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coldfix/udiskie/compare/v2.7.0...v2.8.1

Changelog: https://github.com/coldfix/udiskie/blob/v2.8.1/CHANGES.rst
---
 pkgs/by-name/ud/udiskie/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ud/udiskie/package.nix b/pkgs/by-name/ud/udiskie/package.nix
index b1034233a818..4779e2728320 100644
--- a/pkgs/by-name/ud/udiskie/package.nix
+++ b/pkgs/by-name/ud/udiskie/package.nix
@@ -18,7 +18,7 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "udiskie";
-  version = "2.7.0";
+  version = "2.8.1";
 
   pyproject = true;
 
@@ -26,7 +26,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     owner = "coldfix";
     repo = "udiskie";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6vlh1Ggfk4Ehwcmqr0a1YtBjTfCqQqdctkXqdS1BSis=";
+    hash = "sha256-nK+8dZkx9QlBnODcLYUGPd0Tq6I1iO/gfThSJVz0YSA=";
   };
 
   patches = [
