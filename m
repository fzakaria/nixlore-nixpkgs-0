From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] home-assistant-custom-components.planta: 1.4.0 -> 1.5.0
Date: Mon, 23 Nov 2026 23:07:47 +0000
Message-ID: <592317.patch.ded14625a1e2@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/ded14625a1e254b1d2b6601e96604d329e22afe8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/natekspencer/ha-planta/compare/1.4.0...1.5.0

Changelog: https://github.com/natekspencer/ha-planta/releases/tag/1.5.0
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
