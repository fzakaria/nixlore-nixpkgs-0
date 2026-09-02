From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/93] python3Packages.music-assistant-client: 1.4.3 -> 1.5.1
Date: Wed, 02 Sep 2026 20:39:41 +0000
Message-ID: <559280.patch.221193056954@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/2211930569540b3b310b45e30b1ad0b935069428
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/client/compare/v1.4.3...v1.5.1

Changelog: https://github.com/music-assistant/client/releases/tag/v1.5.1
---
 .../python-modules/music-assistant-client/default.nix        | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/music-assistant-client/default.nix b/pkgs/development/python-modules/music-assistant-client/default.nix
index 175b0b5292f0..7c0e082acbb9 100644
--- a/pkgs/development/python-modules/music-assistant-client/default.nix
+++ b/pkgs/development/python-modules/music-assistant-client/default.nix
@@ -11,19 +11,18 @@
   aiohttp,
   music-assistant-models,
   orjson,
-
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "music-assistant-client";
-  version = "1.4.3";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M14H28TABXwJrr3OjcWyvNufEItXeJLfEL78anGLj7o=";
+    hash = "sha256-8EsLeRtPH/YZyl8uKyzA1L5n+6lkGAFqYipVbaW4sSg=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
