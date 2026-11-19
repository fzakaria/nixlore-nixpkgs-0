From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.arpscan_tracker: 2.2.2 -> 2.3.0
Date: Thu, 19 Nov 2026 03:04:03 +0000
Message-ID: <590205.patch.42eabdf7d5f2@nixpkgs.nixlore.dev>
In-Reply-To: <590205@nixpkgs.nixlore.dev>
References: <590205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590205/commits/42eabdf7d5f2f56da4d520c544cf210d25164423
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/arpscan_tracker/package.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
index f9b3e9938f8f..d23101e5134d 100644
--- a/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/arpscan_tracker/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "arpscan_tracker";
-  version = "2.2.2";
+  version = "2.3.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-arpscan_tracker";
     tag = version;
-    hash = "sha256-IzjqyW5hsbOwJvPykQw7lTbUucQZBY7c1LGkvpz3PQo=";
+    hash = "sha256-m/fJFLUwiVjj/jiPKozxTyDhzP+PB/wGuC2RVEfEl8w=";
   };
 
   dependencies = [
