From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.ingress: 1.2.10 -> 1.3.0
Date: Thu, 26 Mar 2026 03:17:02 +0000
Message-ID: <503580.patch.d5af8d042da5@nixpkgs.nixlore.dev>
In-Reply-To: <503580@nixpkgs.nixlore.dev>
References: <503580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503580/commits/d5af8d042da597195b09b0ac5d982a752b7ceae9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/ingress/package.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/ingress/package.nix b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
index 3d4fe928f31c..b98db4f02014 100644
--- a/pkgs/servers/home-assistant/custom-components/ingress/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/ingress/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "lovelylain";
   domain = "ingress";
-  version = "1.2.10";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "hass_ingress";
     tag = version;
-    hash = "sha256-wenazww4eoO6qnHksRqPNw8Lee3EVyJ3lvc+qa+3I/0=";
+    hash = "sha256-TvKmWDYiO4HlRWdsoya2fJalbIQnMzDodQWB9o6yGAo=";
   };
 
   meta = {
