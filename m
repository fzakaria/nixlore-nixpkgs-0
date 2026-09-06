From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] home-assistant-custom-components.ecoflow_ble: 1.1.0 -> 1.1.1
Date: Sun, 06 Sep 2026 01:28:52 +0000
Message-ID: <560380.patch.35e981591a03@nixpkgs.nixlore.dev>
In-Reply-To: <560380@nixpkgs.nixlore.dev>
References: <560380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560380/commits/35e981591a0323d6271b303d6d362f06bbad9e95
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v1.1.0...v1.1.1

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.1.1
---
 .../home-assistant/custom-components/ecoflow_ble/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
index 9163e2c49c1f..fcd80ea0fa10 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "1.1.0";
+  version = "1.1.1";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-HyJeqkRPdj8Np5XUAVNjqW5xbOEOyTUhofLQwo/dfo8=";
+    hash = "sha256-N1LDWje8CJBi07vZLleUbs89XFM1cWacofMnKzhdwi0=";
   };
 
   dependencies = [
