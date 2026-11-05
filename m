From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.llm_intents: 1.11.1 -> 1.12.0
Date: Thu, 05 Nov 2026 09:33:08 +0000
Message-ID: <583536.patch.440a907d42f6@nixpkgs.nixlore.dev>
In-Reply-To: <583536@nixpkgs.nixlore.dev>
References: <583536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583536/commits/440a907d42f6836b2f409a948c9285a7b89c8f0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/llm_intents/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index 0847ff00c757..857528e096d8 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.11.1";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-xXyFUR20hovYVM5YgvwvghNVv2Zpex8kK1ZsQQ5kVvs=";
+    hash = "sha256-nYGgIdKLMGiUtmy24q5tJoTKORKW71qjakyjzjw4o4E=";
   };
 
   dependencies = [
