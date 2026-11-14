From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openai-tts: 3.11 -> 3.12
Date: Sat, 14 Nov 2026 01:25:36 +0000
Message-ID: <587926.patch.4ec7a95565ba@nixpkgs.nixlore.dev>
In-Reply-To: <587926@nixpkgs.nixlore.dev>
References: <587926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587926/commits/4ec7a95565ba21e07e7281ed65eccf2524407212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sfortis/openai_tts/compare/v3.11...v3.12

Changelog: https://github.com/sfortis/openai_tts/releases/tag/v3.12
---
 .../home-assistant/custom-components/openai-tts/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
index 94155c0efa05..4b4f67c6e5d2 100644
--- a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sfortis";
   domain = "openai_tts";
-  version = "3.11";
+  version = "3.12";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "openai_tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eBSp1gKPB7NE2zJgs8+czdUrEN1qg7vsKSzr+5484pk=";
+    hash = "sha256-KM8S8ypbn3s1ninuW64/FEOIW/BIcv6B32GhGvKr0R4=";
   };
 
   dependencies = [ sentence-stream ];
