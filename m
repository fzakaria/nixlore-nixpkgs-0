From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.econet300: 1.3.0 -> 1.3.2
Date: Wed, 02 Sep 2026 08:27:59 +0000
Message-ID: <559043.patch.23a505fb1f7b@nixpkgs.nixlore.dev>
In-Reply-To: <559043@nixpkgs.nixlore.dev>
References: <559043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559043/commits/23a505fb1f7b90706b418d221f5c539d771d36e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/econet300/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/econet300/package.nix b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
index 884ae505cff6..e15dfd811d8e 100644
--- a/pkgs/servers/home-assistant/custom-components/econet300/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/econet300/package.nix
@@ -5,7 +5,7 @@
 }:
 
 buildHomeAssistantComponent (finalAttrs: {
-  version = "1.3.0";
+  version = "1.3.2";
   domain = "econet300";
   owner = "jontofront";
 
@@ -13,7 +13,7 @@ buildHomeAssistantComponent (finalAttrs: {
     owner = "jontofront";
     repo = "ecoNET-300-Home-Assistant-Integration";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-E5C0onRXNlzxwqz/Z653CRi/xT8FA+uOWiwOX3rkdlg=";
+    hash = "sha256-Kbtp5yTsi7QEVaHrK+g/JcS9B3xS1TsH3t54lTPNgAI=";
   };
 
   meta = {
