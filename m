From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/21] home-assistant-custom-components.dreo: 1.9.10 -> 1.9.12
Date: Wed, 10 Jun 2026 00:16:33 +0000
Message-ID: <530148.patch.9a62c689be8f@nixpkgs.nixlore.dev>
In-Reply-To: <530148@nixpkgs.nixlore.dev>
References: <530148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530148/commits/9a62c689be8f145453c1969b70043da4b48aa720
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JeffSteinbok/hass-dreo/compare/v1.9.10...v1.9.12

Changelog: https://github.com/JeffSteinbok/hass-dreo/releases/tag/v1.9.12
---
 .../servers/home-assistant/custom-components/dreo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dreo/package.nix b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
index d0d0f42b617e..c7942bb4d5ce 100644
--- a/pkgs/servers/home-assistant/custom-components/dreo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dreo/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "JeffSteinbok";
   domain = "dreo";
-  version = "1.9.10";
+  version = "1.9.12";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass-dreo";
     tag = "v${version}";
-    hash = "sha256-kzZzsZMJa0ypQHWbGS+q84frkkLszqbH7CehIYFOJu8=";
+    hash = "sha256-CMp3UIpLSpqTL0EGH6z5bvqOd68Ay8o7bDDdjNMawWg=";
   };
 
   dependencies = [ websockets ];
