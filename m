From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] home-assistant-custom-components.volvo_cars: with lib; cleanup
Date: Sat, 19 Jul 2025 08:36:22 +0000
Message-ID: <426606.patch.11405a0666a7@nixpkgs.nixlore.dev>
In-Reply-To: <426606@nixpkgs.nixlore.dev>
References: <426606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426606/commits/11405a0666a7716b62886d3a1b497ea4553f422b
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/volvo_cars/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
index 526f9b7ed0bb..5c606320246a 100644
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
@@ -16,14 +16,14 @@ buildHomeAssistantComponent rec {
     hash = "sha256-2eTUIbwAadJsOp1ETDY6+cEPVMOzhj1otEyzobysqaY=";
   };
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/thomasddn/ha-volvo-cars/releases/tag/${src.tag}";
     homepage = "https://github.com/thomasddn/ha-volvo-cars";
     description = "Volvo Cars Home Assistant integration";
-    maintainers = with maintainers; [
+    maintainers = with lib.maintainers; [
       matteopacini
       seberm
     ];
-    license = licenses.gpl3Only;
+    license = lib.licenses.gpl3Only;
   };
 }
