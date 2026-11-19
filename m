From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytz: 2026.5 -> 2026.6
Date: Thu, 19 Nov 2026 07:02:37 +0000
Message-ID: <590258.patch.2659c334d95b@nixpkgs.nixlore.dev>
In-Reply-To: <590258@nixpkgs.nixlore.dev>
References: <590258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590258/commits/2659c334d95bc0579d7dc154147a4791de168e27
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://launchpad.net/pytz/+announcements
---
 pkgs/development/python-modules/pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytz/default.nix b/pkgs/development/python-modules/pytz/default.nix
index 8be2558b5c48..936d6a834f32 100644
--- a/pkgs/development/python-modules/pytz/default.nix
+++ b/pkgs/development/python-modules/pytz/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytz";
-  version = "2026.5";
+  version = "2026.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-+iNyS5xIZUO5/1SjJ+51aayDreVLua/Q/BhnZiBAHIY=";
+    hash = "sha256-Ow/CcncHZj1uUXk29ET9ioskDx/DL0v37gMnQkWUUoQ=";
   };
 
   postPatch = ''
