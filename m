From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.aioipp: 0.21.1 -> 0.21.2
Date: Thu, 03 Dec 2026 01:24:33 +0000
Message-ID: <596878.patch.7037a2727666@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/7037a2727666432718866997d2f4912b0ff03061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brianegge/aioipp/compare/0.21.1...0.21.2

Changelog: https://github.com/brianegge/aioipp/releases/tag/0.21.2
---
 pkgs/development/python-modules/aioipp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioipp/default.nix b/pkgs/development/python-modules/aioipp/default.nix
index d832fccc0252..04a2d860755c 100644
--- a/pkgs/development/python-modules/aioipp/default.nix
+++ b/pkgs/development/python-modules/aioipp/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aioipp";
-  version = "0.21.1";
+  version = "0.21.2";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -27,7 +27,7 @@ buildPythonPackage (finalAttrs: {
     owner = "brianegge";
     repo = "aioipp";
     tag = finalAttrs.version;
-    hash = "sha256-jqOSUYHbf/TonO5fHO+Cy99wIiRxmjRUb+PlQMN9/88=";
+    hash = "sha256-9a6qPRSn8NEk7QF/nWWiku2rh053AqHbbD/aRMYFPAM=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
