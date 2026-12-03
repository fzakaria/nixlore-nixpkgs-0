From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.music-assistant-client: 1.6.0 -> 1.8.1
Date: Thu, 03 Dec 2026 01:25:14 +0000
Message-ID: <596878.patch.ad78ab3d25c6@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/ad78ab3d25c6c2ff116471178718388ff410ccc0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/client/compare/v1.6.0...v1.8.1

Changelog: https://github.com/music-assistant/client/releases/tag/v1.8.1
---
 .../python-modules/music-assistant-client/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/music-assistant-client/default.nix b/pkgs/development/python-modules/music-assistant-client/default.nix
index cccd88896444..05de197c42c7 100644
--- a/pkgs/development/python-modules/music-assistant-client/default.nix
+++ b/pkgs/development/python-modules/music-assistant-client/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "music-assistant-client";
-  version = "1.6.0";
+  version = "1.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "music-assistant";
     repo = "client";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BPFx8/G4XfzuOLmssMMhVppmPgKFrdI/R6OKneoToT4=";
+    hash = "sha256-gS0wOI4DvVtZj9KzVzU0Clv7SPn83ujrspW6+BHRKEg=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
