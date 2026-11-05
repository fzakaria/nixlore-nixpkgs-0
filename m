From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.local_openai: 1.13.0 -> 1.15.0
Date: Thu, 05 Nov 2026 21:41:57 +0000
Message-ID: <583793.patch.c16ce1df2a4a@nixpkgs.nixlore.dev>
In-Reply-To: <583793@nixpkgs.nixlore.dev>
References: <583793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583793/commits/c16ce1df2a4a436e0074dfcbee38bef8b041d664
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/local_openai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
index d64b2f050960..e664274bd3fc 100644
--- a/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/local_openai/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "skye-harris";
   domain = "local_openai";
-  version = "1.13.0";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "hass_local_openai_llm";
     tag = finalAttrs.version;
-    hash = "sha256-gyGQeOiXksjqJ8mH7RSVB3qH5rZGIGduJIqLWIAvNDQ=";
+    hash = "sha256-il00Hxf/5SQyxHtSJhniwFa5Gs9ghHFuYLckzqYFOrg=";
   };
 
   dependencies = [
