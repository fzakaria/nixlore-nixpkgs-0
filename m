From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/93] python3Packages.hass-nabucasa: 2.2.0 -> 2.7.0
Date: Wed, 02 Sep 2026 20:39:35 +0000
Message-ID: <559280.patch.0afaa5969853@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/0afaa5969853d13e648f1f78655a7446a728cc93
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.3.0
Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.4.0
Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.5.0
Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.6.0
Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.7.0
Diff: https://github.com/NabuCasa/hass-nabucasa/compare/2.2.0...2.7.0
---
 pkgs/development/python-modules/hass-nabucasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index c65804a5f894..c4bb88c3c594 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hass-nabucasa";
-  version = "2.2.0";
+  version = "2.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = finalAttrs.version;
-    hash = "sha256-+HRyXdl/gw/dhZ+T3peinD5FMm0O/M87Uu/wyLU1eJs=";
+    hash = "sha256-neW9v4o0Au9+AYmfzDoGXHOLMvHzQcloinmaZ7O98HY=";
   };
 
   postPatch = ''
