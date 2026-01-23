From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/16] home-assistant-custom-components.volkswagencarnet: 5.4.1 -> 5.4.5
Date: Fri, 23 Jan 2026 21:40:46 +0000
Message-ID: <483194.patch.eaa647b44d9b@nixpkgs.nixlore.dev>
In-Reply-To: <483194@nixpkgs.nixlore.dev>
References: <483194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483194/commits/eaa647b44d9baa80fd4f0f507d13b995ad1fe674
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/homeassistant-volkswagencarnet/compare/v5.4.1...v5.4.5

Changelog: https://github.com/robinostlund/homeassistant-volkswagencarnet/releases/tag/v5.4.5
---
 .../custom-components/volkswagencarnet/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
index d4b236d96e60..02183f329bf2 100644
--- a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "robinostlund";
   domain = "volkswagencarnet";
-  version = "5.4.1";
+  version = "5.4.5";
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "homeassistant-volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-nlidbT5dILw4rin4uUDQ8OSqUijpQuoePk20UIl5Uvo=";
+    hash = "sha256-Ye++ialp9ryC6J+ZXrRqLkuLct6sbk3+NknZo4sx4hc=";
   };
 
   postPatch = ''
