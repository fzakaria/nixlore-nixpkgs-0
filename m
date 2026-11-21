From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.hildebrand_glow_ihd: 1.8.0 -> 1.9.3
Date: Sat, 21 Nov 2026 19:35:19 +0000
Message-ID: <591434.patch.27e691eb2833@nixpkgs.nixlore.dev>
In-Reply-To: <591434@nixpkgs.nixlore.dev>
References: <591434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591434/commits/27e691eb2833ff278d446248607dc79d01e75c72
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/hildebrand_glow_ihd/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
index 3c7426a4e783..216011493961 100644
--- a/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/hildebrand_glow_ihd/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "megakid";
   domain = "hildebrand_glow_ihd";
-  version = "1.8.0";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha_hildebrand_glow_ihd_mqtt";
     tag = "v${version}";
-    hash = "sha256-13NmNHaCYDZkWK5uqKeTZlB84UuThNLOAYaPS4QfTKY=";
+    hash = "sha256-DvE6DtBkdA7NOzrnCSoou2eNwXTqXzyGmabHfitrtOg=";
   };
 
   passthru.updateScript = nix-update-script { };
