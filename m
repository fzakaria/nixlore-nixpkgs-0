From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/37] home-assistant-custom-components.ef_ble: 1.2.0 -> 1.2.1
Date: Fri, 16 Oct 2026 21:02:00 +0000
Message-ID: <574983.patch.878fec1c4b70@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/878fec1c4b702519dd122590a8457a5eb686fee0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rabits/ha-ef-ble/compare/v1.2.0...v1.2.1

Changelog: https://github.com/rabits/ha-ef-ble/releases/tag/v1.2.1
---
 .../home-assistant/custom-components/ef_ble/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix b/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
index 9c803e180fcd..4a94e7210f83 100644
--- a/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ef_ble/package.nix
@@ -17,13 +17,13 @@
 buildHomeAssistantComponent rec {
   owner = "rabits";
   domain = "ef_ble";
-  version = "1.2.0";
+  version = "1.2.1";
 
   src = fetchFromGitHub {
     owner = "rabits";
     repo = "ha-ef-ble";
     tag = "v${version}";
-    hash = "sha256-Iq9/JqfDnB27Z8fSSKAyxFiU3swkMAeCWbJbSHVsK4A=";
+    hash = "sha256-0kH/Na6KxlCGnZO5PInblioHMokoMA//g/3yhRSBoQw=";
   };
 
   dependencies = [
