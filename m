From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hildebrand_glow_ihd: set license
Date: Tue, 05 May 2026 14:50:09 +0000
Message-ID: <516892.patch.4a7601e1e344@nixpkgs.nixlore.dev>
In-Reply-To: <516892@nixpkgs.nixlore.dev>
References: <516892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516892/commits/4a7601e1e3447e19c513492be2764ffe85da80f9
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reason: could not finde any license in the source code
---
 .../custom-components/hildebrand_glow_ihd/package.nix            | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
index 68cd1f9464f9..3c7426a4e783 100644
--- a/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
@@ -24,5 +24,6 @@ buildHomeAssistantComponent rec {
     description = "Home Assistant integration for local MQTT Hildebrand Glow IHD";
     homepage = "https://github.com/megakid/ha_hildebrand_glow_ihd_mqtt";
     maintainers = with lib.maintainers; [ CodedNil ];
+    license = lib.licenses.unfree;
   };
 }
