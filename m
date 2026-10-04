From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openai-tts: 3.9.2 -> 3.10.2
Date: Sun, 04 Oct 2026 20:39:03 +0000
Message-ID: <570274.patch.596c22a9a147@nixpkgs.nixlore.dev>
In-Reply-To: <570274@nixpkgs.nixlore.dev>
References: <570274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570274/commits/596c22a9a1472e20c87a5edf88212ed081416685
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sfortis/openai_tts/compare/v3.9.2...v3.10.2

Changelog: https://github.com/sfortis/openai_tts/releases/tag/v3.10.2
---
 .../home-assistant/custom-components/openai-tts/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
index e7da3a5e5520..a890ffe84d08 100644
--- a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sfortis";
   domain = "openai_tts";
-  version = "3.9.2";
+  version = "3.10.2";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "openai_tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z7PB1/UFdj8GvRIaAgDOBDSXjxfMky63/FRbr4Euj4w=";
+    hash = "sha256-EWccy3XtFHL8+jiZNXhkw3lDgcgcPumbdwH+sd+f49Y=";
   };
 
   dependencies = [ sentence-stream ];
