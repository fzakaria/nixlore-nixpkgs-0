From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] home-assistant-custom-components.homematicip_local: 2.9.1 -> 2.10.0
Date: Fri, 28 Aug 2026 05:20:12 +0000
Message-ID: <557252.patch.93736ff4f12a@nixpkgs.nixlore.dev>
In-Reply-To: <557252@nixpkgs.nixlore.dev>
References: <557252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557252/commits/93736ff4f12a6c37df5d5aaf3d65d40b41d673c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/custom_homematic/compare/2.9.1...2.10.0

Changelog: https://github.com/SukramJ/custom_homematic/blob/2.10.0/changelog.md
---
 .../custom-components/homematicip_local/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
index c5a6094341fd..1d0b0f176066 100644
--- a/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/homematicip_local/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "SukramJ";
   domain = "homematicip_local";
-  version = "2.9.1";
+  version = "2.10.0";
 
   src = fetchFromGitHub {
     owner = "SukramJ";
     repo = "custom_homematic";
     tag = version;
-    hash = "sha256-zBtTqNxmOD844rBxPyHGCkE3GLYUH8mI5qBtPdxz24o=";
+    hash = "sha256-QJtINxZo0Lau8oNpZcjV3Cwt91c0T5WeD2O5RybhTAU=";
   };
 
   postPatch = ''
