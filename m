From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/27] home-assistant-custom-components.solax_modbus: 2026.11.03 -> 2026.11.04
Date: Mon, 23 Nov 2026 23:07:50 +0000
Message-ID: <592317.patch.199efdcb81ec@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/199efdcb81ec6063396c6c72d84b6d8bd6618f22
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wills106/homeassistant-solax-modbus/compare/2026.11.03...2026.11.04

Changelog: https://github.com/wills106/homeassistant-solax-modbus/releases/tag/2026.11.04
---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index d0379d1b6823..ee04e349d680 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.11.03";
+  version = "2026.11.04";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-ktHhCm1LF0YGxKYYLzHas4dJYBhNCIrLqzyuEUtlM1M=";
+    hash = "sha256-sHT8h/vOTD/Y730An/3OpfWB8ZghZ/78F528IZodTUI=";
   };
 
   ignoreVersionRequirement = [
