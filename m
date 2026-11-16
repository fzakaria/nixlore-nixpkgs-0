From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_openai: 1.15.1 -> 1.16.0
Date: Mon, 16 Nov 2026 16:58:36 +0000
Message-ID: <589095.patch.16af1595aa33@nixpkgs.nixlore.dev>
In-Reply-To: <589095@nixpkgs.nixlore.dev>
References: <589095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589095/commits/16af1595aa33442e5750dea1f3ce3eeaf633def9
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/hass_local_openai_llm/compare/1.15.1...1.16.0

Changelog: https://github.com/skye-harris/hass_local_openai_llm/releases/tag/1.16.0
---
 .../home-assistant/custom-components/local_openai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
index b443c97c36e4..22a907ca9c13 100644
--- a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "local_openai";
-  version = "1.15.1";
+  version = "1.16.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass_local_openai_llm";
     tag = finalAttrs.version;
-    hash = "sha256-UrAupdcMB2NsR2UdFiLFbTQuBUohkFPGj2egUgCa5zU=";
+    hash = "sha256-ZDohR8t6YX8mjkGpxxO6lhM2dw/Z1sWL8d9o2MzUdVE=";
   };
 
   dependencies = [
