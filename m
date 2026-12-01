From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.blueprints-updater: 2.18.0 -> 2.19.0
Date: Tue, 01 Dec 2026 05:24:00 +0000
Message-ID: <595948.patch.805637fba2e5@nixpkgs.nixlore.dev>
In-Reply-To: <595948@nixpkgs.nixlore.dev>
References: <595948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595948/commits/805637fba2e5dd33ab98df970123c93f768e305b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/blueprints-updater/package.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
index 2d6dca4d0309..8a1a9b3dc17e 100644
--- a/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/blueprints-updater/package.nix
@@ -14,13 +14,13 @@
 buildHomeAssistantComponent rec {
   owner = "luuquangvu";
   domain = "blueprints_updater";
-  version = "2.18.0";
+  version = "2.19.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "blueprints-updater";
     tag = version;
-    hash = "sha256-UnFvBOZ/nPlmMc/pkDcBBSGozHaVdsjCYiPn1usqf3A=";
+    hash = "sha256-fx5P4eH/OrsTBH4mJ/sYVUNTPtR9GcI4q8X9TxyyEn8=";
   };
 
   patches = [
