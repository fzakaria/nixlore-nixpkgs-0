From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.gtfs-realtime: 0.4.11 -> 0.4.12
Date: Sun, 29 Nov 2026 13:45:02 +0000
Message-ID: <595039.patch.29ab29ed93c9@nixpkgs.nixlore.dev>
In-Reply-To: <595039@nixpkgs.nixlore.dev>
References: <595039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595039/commits/29ab29ed93c9d5dcf62975f1caeaf0dec774add4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/gtfs-realtime/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index a8efb06d1059..c2c2b17cc6e3 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "bcpearce";
   domain = "gtfs_realtime";
-  version = "0.4.11";
+  version = "0.4.12";
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "homeassistant-gtfs-realtime";
     tag = version;
-    hash = "sha256-MQ7mHYsNkYARIpBSeqnBRh/fT3huvj7nCtCmPY5Kh2A=";
+    hash = "sha256-mIiu8uaFpEQEPGrRT2ykWe+Rj5NoDkN6OhbBEpWjsRg=";
   };
 
   dependencies = [ gtfs-station-stop ];
