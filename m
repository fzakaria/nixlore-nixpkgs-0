From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/31] home-assistant-custom-components.ef_ble: 1.2.1 -> 1.3.0
Date: Fri, 23 Oct 2026 20:24:26 +0000
Message-ID: <578029.patch.86a6125cbd20@nixpkgs.nixlore.dev>
In-Reply-To: <578029@nixpkgs.nixlore.dev>
References: <578029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578029/commits/86a6125cbd2008d7575c8f94ba34fa78278baa35
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v1.2.1...v1.3.0

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.3.0
---
 .../home-assistant/custom-components/ef_ble/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
index 4a94e7210f83..9f3328ebb66b 100644
--- a/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "1.2.1";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-0kH/Na6KxlCGnZO5PInblioHMokoMA//g/3yhRSBoQw=";
+    hash = "sha256-B/r/VK4qz22oa5zQ+UwaIMGK8/OUiuNrSBkKnDa1K7M=";
   };
 
   dependencies = [
