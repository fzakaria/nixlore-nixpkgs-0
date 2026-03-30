From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/76] home-assistant-custom-components.sun2: 3.4.3 -> 4.0.0b5
Date: Mon, 30 Mar 2026 05:27:20 +0000
Message-ID: <504899.patch.700ddfe4521a@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/700ddfe4521a37c93748e71648b9a3bddd1544e0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pnbruckner/ha-sun2/compare/3.4.3...4.0.0b5

Changelog: https://github.com/pnbruckner/ha-sun2/releases/tag/4.0.0b5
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
