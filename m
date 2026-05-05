From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ecoflow_cloud: set license
Date: Tue, 05 May 2026 14:50:25 +0000
Message-ID: <516893.patch.f0b62afcfdeb@nixpkgs.nixlore.dev>
In-Reply-To: <516893@nixpkgs.nixlore.dev>
References: <516893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516893/commits/f0b62afcfdeb17313bc0438546ae1a3062007e1c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

source: https://github.com/tolwi/hassio-ecoflow-cloud/blob/main/LICENSE
---
 .../home-assistant/custom-components/ecoflow_cloud/package.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
index c575a7ab9ba3..80b9059824d1 100644
--- a/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ecoflow_cloud/package.nix
@@ -33,6 +33,6 @@ buildHomeAssistantComponent rec {
     description = "Home Assistant component for EcoFlow Cloud";
     homepage = "https://github.com/tolwi/hassio-ecoflow-cloud";
     maintainers = with lib.maintainers; [ ananthb ];
-    # license = lib.licenses.asl20;
+    license = lib.licenses.asl20;
   };
 }
