From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] home-assistant-custom-components.frigate: 5.11.0 -> 5.13.0
Date: Thu, 18 Dec 2025 14:21:48 +0000
Message-ID: <472040.patch.d322c09b455e@nixpkgs.nixlore.dev>
In-Reply-To: <472040@nixpkgs.nixlore.dev>
References: <472040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472040/commits/d322c09b455e1c3c3f17a944d88be838af0a065c
X-GitHub-Login: Guruk13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.12.0
https://github.com/blakeblackshear/frigate-hass-integration/releases/tag/v5.13.0
---
 .../home-assistant/custom-components/frigate/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigate/package.nix b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
index d303600c28a5..8c1cbc8afd82 100644
--- a/pkgs/servers/home-assistant/custom-components/frigate/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigate/package.nix
@@ -18,13 +18,13 @@
 buildHomeAssistantComponent rec {
   owner = "blakeblackshear";
   domain = "frigate";
-  version = "5.11.0";
+  version = "5.13.0";
 
   src = fetchFromGitHub {
     owner = "blakeblackshear";
     repo = "frigate-hass-integration";
     tag = "v${version}";
-    hash = "sha256-cXjf5e4gbkvRS43xnpmL1lSaSvhts4eMetEqTP/RCOo=";
+    hash = "sha256-etYPrWa4xzfFm1QQuxh+rJqeoQ3P/nITM6GxJA/tPAA=";
   };
 
   dependencies = [ hass-web-proxy-lib ];
