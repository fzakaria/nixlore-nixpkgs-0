From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] home-assistant-custom-components.llm_intents: 1.10.3 -> 1.11.1
Date: Fri, 23 Oct 2026 20:24:29 +0000
Message-ID: <578029.patch.80a7810bd561@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/80a7810bd561ca8eff0d8f2bd1b127d0aef1f88f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/llm_intents/compare/1.10.3...1.11.1

Changelog: https://github.com/skye-harris/llm_intents/releases/tag/1.11.1
---
 .../home-assistant/custom-components/llm_intents/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index f5f8636010aa..335223ab664e 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.10.3";
+  version = "1.11.1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-6YwANxkYHX8KqT3Snioq/YzL7ftdL8NGUGNygrYgrbQ=";
+    hash = "sha256-xXyFUR20hovYVM5YgvwvghNVv2Zpex8kK1ZsQQ5kVvs=";
   };
 
   dependencies = [
