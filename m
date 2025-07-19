From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] home-assistant-custom-components.volvo_cars: add maintainer
Date: Sat, 19 Jul 2025 08:36:21 +0000
Message-ID: <426606.patch.58c6b37b696b@nixpkgs.nixlore.dev>
In-Reply-To: <426606@nixpkgs.nixlore.dev>
References: <426606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426606/commits/58c6b37b696b637e32816e22a373a691bd3242fa
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/volvo_cars/package.nix  | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
index 3b37807bf3f0..526f9b7ed0bb 100644
--- a/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volvo_cars/package.nix
@@ -20,7 +20,10 @@ buildHomeAssistantComponent rec {
     changelog = "https://github.com/thomasddn/ha-volvo-cars/releases/tag/${src.tag}";
     homepage = "https://github.com/thomasddn/ha-volvo-cars";
     description = "Volvo Cars Home Assistant integration";
-    maintainers = with maintainers; [ seberm ];
+    maintainers = with maintainers; [
+      matteopacini
+      seberm
+    ];
     license = licenses.gpl3Only;
   };
 }
