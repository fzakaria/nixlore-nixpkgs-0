From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] home-assistant-custom-components.volvo_cars: 1.5.4 -> 1.5.6
Date: Sat, 19 Jul 2025 08:36:20 +0000
Message-ID: <426606.patch.73a6c4305148@nixpkgs.nixlore.dev>
In-Reply-To: <426606@nixpkgs.nixlore.dev>
References: <426606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426606/commits/73a6c4305148235532bd795dea07a8c84117a256
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release notes 1.5.5:
https://github.com/thomasddn/ha-volvo-cars/releases/tag/v1.5.5
release notes 1.5.6:
https://github.com/thomasddn/ha-volvo-cars/releases/tag/v1.5.6
---
 .../home-assistant/custom-components/volvo_cars/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
index 765efc08c5d4..3b37807bf3f0 100644
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "thomasddn";
   domain = "volvo_cars";
-  version = "1.5.4";
+  version = "1.5.6";
 
   src = fetchFromGitHub {
     owner = "thomasddn";
     repo = "ha-volvo-cars";
     tag = "v${version}";
-    hash = "sha256-oAGUa8KxLbzZs7xw/P9kwwG/ija03HXJ4jACluUd048=";
+    hash = "sha256-2eTUIbwAadJsOp1ETDY6+cEPVMOzhj1otEyzobysqaY=";
   };
 
   meta = with lib; {
