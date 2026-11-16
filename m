From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.entity-notes: 3.4.1 -> 3.5.0
Date: Mon, 16 Nov 2026 16:52:26 +0000
Message-ID: <589091.patch.4715baff9869@nixpkgs.nixlore.dev>
In-Reply-To: <589091@nixpkgs.nixlore.dev>
References: <589091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589091/commits/4715baff9869a3c42924832d0ee62c848c730c71
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/martindell/ha-entity-notes/compare/v3.4.1...v3.5.0

Changelog: https://github.com/martindell/ha-entity-notes/releases/tag/v3.5.0
---
 .../home-assistant/custom-components/entity-notes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
index eef2433d7a13..d4de2102e4f2 100644
--- a/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/entity-notes/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "martindell";
   domain = "entity_notes";
-  version = "3.4.1";
+  version = "3.5.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-entity-notes";
     tag = "v${version}";
-    hash = "sha256-kelzbVVXTozW8oqDII438J6EnYBoQrCk+LAF/qnO5EY=";
+    hash = "sha256-I2qQq31OhK4lBLx+TO0BRWOvjtwsLWE/kJXwsCgUrYE=";
   };
 
   dependencies = [
