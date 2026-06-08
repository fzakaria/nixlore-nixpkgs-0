From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.roborock_custom_map: 0.1.5 -> 0.1.6
Date: Mon, 08 Jun 2026 09:54:01 +0000
Message-ID: <529457.patch.84339f393a86@nixpkgs.nixlore.dev>
In-Reply-To: <529457@nixpkgs.nixlore.dev>
References: <529457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529457/commits/84339f393a8621f0eb88e9b5b1dd182328e2acb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/roborock_custom_map/package.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix b/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix
index 19de0c7d5f38..688fe7bccba1 100644
--- a/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/roborock_custom_map/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "Lash-L";
   domain = "roborock_custom_map";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "Lash-L";
     repo = "RoborockCustomMap";
     tag = version;
-    hash = "sha256-tAMkGDDCrTwOq6BqA4fu9PsVqa3AjFAl/VNI94BMGfI=";
+    hash = "sha256-zAKGlhil6UE9Wlz3KhUg2XFIGblj/2jGtxVXP/+ryvw=";
   };
 
   meta = {
