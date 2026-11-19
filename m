From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.urllib3-future: 2.25.906 -> 2.25.907
Date: Thu, 19 Nov 2026 21:17:32 +0000
Message-ID: <590605.patch.def4bcf44b65@nixpkgs.nixlore.dev>
In-Reply-To: <590605@nixpkgs.nixlore.dev>
References: <590605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590605/commits/def4bcf44b65783236e67bbea1ff9ec20f63ef4c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.25.906...2.25.907

Changelog: https://github.com/jawah/urllib3.future/blob/2.25.907/CHANGES.rst
---
 pkgs/development/python-modules/urllib3-future/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 167feda8e316..33042365f9ba 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -26,14 +26,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "urllib3-future";
-  version = "2.25.906";
+  version = "2.25.907";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = finalAttrs.version;
-    hash = "sha256-5P5e2emuBkJXXwddDx9Yt5VpixqJlDnLnv7u0vq/HzY=";
+    hash = "sha256-lTFZu6JCMCiaBpl3qXxPiLIYeHzcJoyTKIatIzq74OU=";
   };
 
   postPatch = ''
