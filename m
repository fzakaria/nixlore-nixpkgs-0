From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.sun2: 3.4.3 -> 4.0.0b5
Date: Mon, 10 Nov 2025 10:28:03 +0000
Message-ID: <460304.patch.1803e30ae515@nixpkgs.nixlore.dev>
In-Reply-To: <460304@nixpkgs.nixlore.dev>
References: <460304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460304/commits/1803e30ae5155f43168cc596621b17acd67f8f53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../servers/home-assistant/custom-components/sun2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/sun2/package.nix b/pkgs/servers/home-assistant/custom-components/sun2/package.nix
index a937e624407c..d90a7eac2575 100644
--- a/pkgs/servers/home-assistant/custom-components/sun2/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/sun2/package.nix
@@ -7,13 +7,13 @@
 buildHomeAssistantComponent rec {
   owner = "pnbruckner";
   domain = "sun2";
-  version = "3.4.3";
+  version = "4.0.0b5";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-sun2";
     tag = version;
-    hash = "sha256-UATxuKTusDkKLWwJq2CupPcF/TIKAmE5VPo3054cwKc=";
+    hash = "sha256-jMin3lnBgAZ0EopvkM2bZ0X7EMSgWfynJDPKpxTppqw=";
   };
 
   meta = rec {
