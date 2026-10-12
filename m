From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openai-tts: 3.10.2 -> 3.11.1b1
Date: Mon, 12 Oct 2026 12:04:45 +0000
Message-ID: <573170.patch.62710b5ce21b@nixpkgs.nixlore.dev>
In-Reply-To: <573170@nixpkgs.nixlore.dev>
References: <573170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573170/commits/62710b5ce21b937efe7c6e4bd164f2505329a639
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/openai-tts/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
index a890ffe84d08..fe45ee939a81 100644
--- a/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openai-tts/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "sfortis";
   domain = "openai_tts";
-  version = "3.10.2";
+  version = "3.11.1b1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "openai_tts";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EWccy3XtFHL8+jiZNXhkw3lDgcgcPumbdwH+sd+f49Y=";
+    hash = "sha256-rukklKD4A/l98ZMP8MXuDtWl59UAfT2hH1+tfpmU1jQ=";
   };
 
   dependencies = [ sentence-stream ];
