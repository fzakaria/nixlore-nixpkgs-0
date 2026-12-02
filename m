From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.frigidaire: 1.0.0b2 -> 0.2.0
Date: Wed, 02 Dec 2026 00:07:32 +0000
Message-ID: <596348.patch.993ea0fc47ca@nixpkgs.nixlore.dev>
In-Reply-To: <596348@nixpkgs.nixlore.dev>
References: <596348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596348/commits/993ea0fc47cad6eaed0a1b77db29f60caee1f8b0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/frigidaire/package.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
index f06a2c60e547..7b4342e0149d 100644
--- a/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/frigidaire/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "bm1549";
   domain = "frigidaire";
-  version = "1.0.0b2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-frigidaire";
     tag = version;
-    hash = "sha256-t5NgHh96Chyz8u1djcopEfkHLIhmnEqQYoQ/GzzrbXE=";
+    hash = "sha256-/dqXSaww2Z/iKAFX8T76L06zJhNkMOhtEivTOjaALg4=";
   };
 
   dependencies = [ frigidaire ];
