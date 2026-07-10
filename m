From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] home-assistant-custom-components.ecoflow_ble: 0.9.4 -> 1.0.1
Date: Fri, 10 Jul 2026 21:43:07 +0000
Message-ID: <540519.patch.e8eee1a2b630@nixpkgs.nixlore.dev>
In-Reply-To: <540519@nixpkgs.nixlore.dev>
References: <540519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540519/commits/e8eee1a2b63077d2046823db3beb63d4f1b5f357
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v0.9.4...v1.0.1

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.0.1
---
 .../home-assistant/custom-components/ecoflow_ble/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
index 10e012e22196..7714ce87a959 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "0.9.4";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-OGU5PkW+H+tIPRwMWFEAMUZbJsm880HurLAdjIV0zG4=";
+    hash = "sha256-LPu4Autma/1MOrfs6FG9cQZFL3kRofVPbScEEZjAi6w=";
   };
 
   dependencies = [
