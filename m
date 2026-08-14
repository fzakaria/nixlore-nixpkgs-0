From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] python3Packages.smartthings-local: 0.1.3 -> 0.1.6
Date: Fri, 14 Aug 2026 19:53:31 +0000
Message-ID: <552745.patch.d0eca70a14c6@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/d0eca70a14c60cb91226060a3ab68ccd27bdf57a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/QuiteYellow/SmartThings-Local/compare/v0.1.3...v0.1.6

Changelog: https://github.com/QuiteYellow/SmartThings-Local/releases/tag/v0.1.6
---
 pkgs/development/python-modules/smartthings-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
index 92795a69e960..a9a947fd208d 100644
--- a/pkgs/development/python-modules/smartthings-local/default.nix
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smartthings-local";
-  version = "0.1.3";
+  version = "0.1.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "QuiteYellow";
     repo = "SmartThings-Local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-HR9S4QE4gp3JxLAFHaPeSqzcP4HPShO1FAgEuQis7AA=";
+    hash = "sha256-4p+N7m17XhINyUFkgzdq8QEFk9GsNw8logc0XP4bIP0=";
   };
 
   build-system = [
