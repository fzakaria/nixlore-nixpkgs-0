From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.solax_modbus: 2026.10.01 -> 2026.10.02
Date: Sun, 01 Nov 2026 12:56:44 +0000
Message-ID: <581741.patch.0ac014d41d80@nixpkgs.nixlore.dev>
In-Reply-To: <581741@nixpkgs.nixlore.dev>
References: <581741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581741/commits/0ac014d41d8042d305d4666b2a8bb0dd4952cfbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/solax_modbus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
index 4fc76921c42e..39a3dcad8c57 100644
--- a/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solax_modbus/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "wills106";
   domain = "solax_modbus";
-  version = "2026.10.01";
+  version = "2026.10.02";
 
   src = fetchFromGitHub {
     owner = "wills106";
     repo = "homeassistant-solax-modbus";
     tag = version;
-    hash = "sha256-DezbFCR4xZviZGaaQfEZ3p/f41dbOkLsdSRo/OiZzKk=";
+    hash = "sha256-+Du9zo6U9RDvz5EhC6H0Xsha8BQHsvbhtUHtI3IOrtE=";
   };
 
   ignoreVersionRequirement = [
