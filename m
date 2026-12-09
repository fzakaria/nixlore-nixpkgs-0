From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] home-assistant-custom-components.cover_time_based: 4.15.0 -> 4.16.0
Date: Wed, 09 Dec 2026 16:42:17 +0000
Message-ID: <599916.patch.c190ea76280b@nixpkgs.nixlore.dev>
In-Reply-To: <599916@nixpkgs.nixlore.dev>
References: <599916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599916/commits/c190ea76280b7a61123033261ab98d794b9f5245
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/cover_time_based/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
index 737d4379b3be..83fa209c9c0f 100644
--- a/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/cover_time_based/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "Sese-Schneider";
   domain = "cover_time_based";
-  version = "4.15.0";
+  version = "4.16.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "ha-cover-time-based";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F9iAQDhDTLPU1XZXCQGELdGsmvdfpI/Va4cFrE48GHM=";
+    hash = "sha256-/JGA/XCsKsYZQx860xvP+m/we7mwItvUI1CNyrpAhug=";
   };
 
   nativeCheckInputs = [
