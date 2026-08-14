From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] home-assistant-custom-components.ecoflow_ble: 1.0.3 -> 1.0.4
Date: Fri, 14 Aug 2026 19:53:27 +0000
Message-ID: <552745.patch.2d21ad836e6e@nixpkgs.nixlore.dev>
In-Reply-To: <552745@nixpkgs.nixlore.dev>
References: <552745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552745/commits/2d21ad836e6e7ebe13ab94ccf4611b2b5acad38f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v1.0.3...v1.0.4

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.0.4
---
 .../home-assistant/custom-components/ecoflow_ble/package.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
index 676ef6523789..48fcc017999a 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_ble/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "1.0.3";
+  version = "1.0.4";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-ufuAqz2aJaW/solzL7aoDyJQYZyp84Jjw9d0gZvDZn0=";
+    hash = "sha256-y3ti/KN4p8odKFaD7uFFHHLCvOt4wkepcYoHKcDcIGw=";
   };
 
   dependencies = [
