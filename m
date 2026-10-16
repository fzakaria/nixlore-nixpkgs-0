From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/37] home-assistant-custom-components.llm_intents: 1.10.2 -> 1.10.3
Date: Fri, 16 Oct 2026 21:02:04 +0000
Message-ID: <574983.patch.a8cac929e3c4@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/a8cac929e3c48d45d311ab7eb5a1f6fbf90e56f6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/skye-harris/llm_intents/compare/1.10.2...1.10.3

Changelog: https://github.com/skye-harris/llm_intents/releases/tag/1.10.3
---
 .../custom-components/llm_intents/package.nix               | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
index 73596813c4eb..f5f8636010aa 100644
--- a/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/llm_intents/package.nix
@@ -3,6 +3,7 @@
   buildHomeAssistantComponent,
   fetchFromGitHub,
   sympy,
+  wikipedia-api,
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
@@ -13,17 +14,18 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "llm_intents";
-  version = "1.10.2";
+  version = "1.10.3";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "llm_intents";
     tag = finalAttrs.version;
-    hash = "sha256-R92E4/89EapxlxQdlKbvuHg9CcVgvNXGpcDr7tvr46E=";
+    hash = "sha256-6YwANxkYHX8KqT3Snioq/YzL7ftdL8NGUGNygrYgrbQ=";
   };
 
   dependencies = [
     sympy
+    wikipedia-api
   ];
 
   nativeCheckInputs = [
