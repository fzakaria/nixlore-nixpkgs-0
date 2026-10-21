From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-lovelace-modules.flightradar24: 2.3.0 -> 2.4.0
Date: Wed, 21 Oct 2026 20:45:20 +0000
Message-ID: <577001.patch.25a2fdf31b9b@nixpkgs.nixlore.dev>
In-Reply-To: <577001@nixpkgs.nixlore.dev>
References: <577001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577001/commits/25a2fdf31b9b0d5441d674afe70e3a5c7b85a5ce
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/flightradar24/package.nix             | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 99298258d965..85c5f14178e9 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.3.0";
+  version = "2.4.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PosY4XkONbQk+9w20TbbNT2q+JuoG0vacbsZ8HfRdg4=";
+    hash = "sha256-AXxNtAqGq/NFZkJhFZ55ZuFul+gNeIxdWrW8lMQxqv4=";
   };
 
   ignoreVersionRequirement = [
@@ -38,7 +38,7 @@ buildHomeAssistantComponent (finalAttrs: {
   meta = {
     description = "Flightradar24 integration for Home Assistant";
     homepage = "https://github.com/AlexandrErohin/home-assistant-flightradar24";
-    changelog = "https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ SuperSandro2000 ];
   };
