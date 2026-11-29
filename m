From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.alarmo: 1.10.19 -> 1.10.20
Date: Sun, 29 Nov 2026 13:05:43 +0000
Message-ID: <595029.patch.d030076d4865@nixpkgs.nixlore.dev>
In-Reply-To: <595029@nixpkgs.nixlore.dev>
References: <595029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595029/commits/d030076d48655adcd0a7b4c0126add3b38ac6000
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/alarmo/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/alarmo/package.nix b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
index 3efc0fa6ad44..1b6d83b901b4 100644
--- a/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/alarmo/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "nielsfaber";
   domain = "alarmo";
-  version = "1.10.19";
+  version = "1.10.20";
 
   src = fetchFromGitHub {
     owner = "nielsfaber";
     repo = "alarmo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YhxEhzQ8g38fMU3ntdES1scmBZuhC15nxoHEmbPHmIo=";
+    hash = "sha256-zThfCT+ydelJCfsJOQQ07nhg/VUm7zSSHRUDh6N43xM=";
   };
 
   postPatch = ''
