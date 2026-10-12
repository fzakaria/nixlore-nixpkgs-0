From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_openai: 1.12.1 -> 1.13.0
Date: Mon, 12 Oct 2026 00:30:33 +0000
Message-ID: <573026.patch.84a5a6daf5de@nixpkgs.nixlore.dev>
In-Reply-To: <573026@nixpkgs.nixlore.dev>
References: <573026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573026/commits/84a5a6daf5dec764722c944e7a28109b3b678839
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/hass_local_openai_llm/compare/1.12.1...1.13.0

Changelog: https://github.com/skye-harris/hass_local_openai_llm/releases/tag/1.13.0
---
 .../home-assistant/custom-components/local_openai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
index c2baaf0f72fc..d64b2f050960 100644
--- a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "local_openai";
-  version = "1.12.1";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass_local_openai_llm";
     tag = finalAttrs.version;
-    hash = "sha256-yx0omm09X6Hh1dEsQCjcwMi0ThtBbfsrTAAnyil6Ri4=";
+    hash = "sha256-gyGQeOiXksjqJ8mH7RSVB3qH5rZGIGduJIqLWIAvNDQ=";
   };
 
   dependencies = [
