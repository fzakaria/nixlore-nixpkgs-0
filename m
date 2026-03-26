From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.tibber_local: fix meta.description
Date: Thu, 26 Mar 2026 22:11:27 +0000
Message-ID: <503868.patch.921ae4ce4c13@nixpkgs.nixlore.dev>
In-Reply-To: <503868@nixpkgs.nixlore.dev>
References: <503868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503868/commits/921ae4ce4c13879e0c725e4c6859eabe5c4b620e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/tibber_local/package.nix   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index c6854b6415f9..6f5cd7a0bb78 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -23,7 +23,7 @@ buildHomeAssistantComponent rec {
 
   meta = {
     changelog = "https://github.com/marq24/ha-tibber-pulse-local/releases/tag/${version}";
-    description = "Home Assistant integration framework for (garbage collection) schedules";
+    description = "Local/LAN Tibber Pulse IR/Bridge Integration for Home Assistant";
     homepage = "https://github.com/marq24/ha-tibber-pulse-local";
     maintainers = with lib.maintainers; [ hensoko ];
     license = lib.licenses.asl20;
