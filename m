From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/64] home-assistant-custom-components.elegoo_printer: 2.3.5 -> 2.4.2
Date: Fri, 31 Oct 2025 22:50:58 +0000
Message-ID: <457380.patch.8cf89ea392cf@nixpkgs.nixlore.dev>
In-Reply-To: <457380@nixpkgs.nixlore.dev>
References: <457380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457380/commits/8cf89ea392cfcc6d6dcb9ed7ceb2983d56fe85d8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v2.4.0
https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v2.4.1
https://github.com/danielcherubini/elegoo-homeassistant/releases/tag/v2.4.2
---
 .../custom-components/elegoo_printer/package.nix            | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
index 61489addccf4..cd074d391502 100644
--- a/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/elegoo_printer/package.nix
@@ -4,6 +4,7 @@
   buildHomeAssistantComponent,
 
   # dependencies
+  aiomqtt,
   colorlog,
   loguru,
   websocket-client,
@@ -18,16 +19,17 @@
 buildHomeAssistantComponent rec {
   owner = "danielcherubini";
   domain = "elegoo_printer";
-  version = "2.3.5";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "danielcherubini";
     repo = "elegoo-homeassistant";
     tag = "v${version}";
-    hash = "sha256-Ekt19lfn0DdedMFhJDDUkqsv7vjS96+lAhWveag6EeE=";
+    hash = "sha256-z55599eTJy5oQeE+BD0AYXtLTKoeKZzvNDurE0/oPYQ=";
   };
 
   dependencies = [
+    aiomqtt
     colorlog
     loguru
     websocket-client
