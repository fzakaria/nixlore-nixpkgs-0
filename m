From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.planta: 1.4.0 -> 1.5.0
Date: Sat, 21 Nov 2026 22:33:10 +0000
Message-ID: <591505.patch.717d08e0eb34@nixpkgs.nixlore.dev>
In-Reply-To: <591505@nixpkgs.nixlore.dev>
References: <591505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591505/commits/717d08e0eb3484010b35ba96cce2123e3afc8a52
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/planta/package.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/planta/package.nix b/pkgs/servers/home-assistant/custom-components/planta/package.nix
index 80a9286be0e9..9d63aa11408a 100644
--- a/pkgs/servers/home-assistant/custom-components/planta/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/planta/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "natekspencer";
   domain = "planta";
-  version = "1.4.0";
+  version = "1.5.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-planta";
     tag = finalAttrs.version;
-    hash = "sha256-nixvelT184Szo98JhLPFySghlCfurHq6MI9EW0j/S9w=";
+    hash = "sha256-bU+ezWBda4IfGMIFTiW72RlVCI0X3OHr7W0qtz1Srd8=";
   };
 
   postPatch = ''
