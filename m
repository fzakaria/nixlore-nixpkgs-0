From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_openai: 1.16.0 -> 1.17.0
Date: Mon, 30 Nov 2026 15:15:36 +0000
Message-ID: <595611.patch.1e999db98406@nixpkgs.nixlore.dev>
In-Reply-To: <595611@nixpkgs.nixlore.dev>
References: <595611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595611/commits/1e999db984062d4d87dae2b0efbafe966bab32cb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/hass_local_openai_llm/compare/1.16.0...1.17.0

Changelog: https://github.com/skye-harris/hass_local_openai_llm/releases/tag/1.17.0
---
 .../home-assistant/custom-components/local_openai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
index 22a907ca9c13..14ccbe07213a 100644
--- a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "local_openai";
-  version = "1.16.0";
+  version = "1.17.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass_local_openai_llm";
     tag = finalAttrs.version;
-    hash = "sha256-ZDohR8t6YX8mjkGpxxO6lhM2dw/Z1sWL8d9o2MzUdVE=";
+    hash = "sha256-TEQb+P0A8m3Q7Mw7sL5nIQ6VBaGfZ9T37NQiLwFKPsQ=";
   };
 
   dependencies = [
