From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.epex_spot: 3.0.0 -> 3.1.0-dev-3
Date: Thu, 27 Nov 2025 10:12:31 +0000
Message-ID: <465556.patch.d67967882b59@nixpkgs.nixlore.dev>
In-Reply-To: <465556@nixpkgs.nixlore.dev>
References: <465556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465556/commits/d67967882b59687bc6fb1ca1cf3049d03de5622b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/epex_spot/package.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
index 1743cbdd8be8..6cc39827a40f 100644
--- a/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/epex_spot/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "mampfes";
   domain = "epex_spot";
-  version = "3.0.0";
+  version = "3.1.0-dev-3";
 
   src = fetchFromGitHub {
     owner = "mampfes";
     repo = "ha_epex_spot";
     tag = version;
-    hash = "sha256-UaPgf0861TaSgawjJCyNjs8hRE5L5vWnyoXENrzCfb4=";
+    hash = "sha256-KQp1BnZiP1+F/SUoL4YwOUwFT1wBu2TRWl6v18BSUiM=";
   };
 
   dependencies = [
