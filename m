From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/32] home-assistant-custom-components.llm_intents: 1.9.0 -> 1.10.0
Date: Sun, 06 Sep 2026 01:28:57 +0000
Message-ID: <560380.patch.634c883d5c35@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/634c883d5c35b606e5554160c93f3c25a61760f7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/llm_intents/compare/1.9.0...1.10.0

Changelog: https://github.com/skye-harris/llm_intents/releases/tag/1.10.0
---
 .../home-assistant/custom-components/llm_intents/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index 4ce6354b151d..9b926d4fe912 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.9.0";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-onmRRRJXxFf9DW0mwuNgZhu2VVTNzd8+E4s1y6+FDDs=";
+    hash = "sha256-RsQEdEhUOyJJBcDtlPYEBzmF4SiXPCF/NSpvg73x5iE=";
   };
 
   dependencies = [
