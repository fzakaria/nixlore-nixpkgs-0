From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.gtfs-realtime: 0.4.12 -> 0.4.13
Date: Wed, 09 Dec 2026 08:13:39 +0000
Message-ID: <599733.patch.e1b86bf2608c@nixpkgs.nixlore.dev>
In-Reply-To: <599733@nixpkgs.nixlore.dev>
References: <599733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599733/commits/e1b86bf2608cf7d817c89268b4787002bdd8a884
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/gtfs-realtime/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index c2c2b17cc6e3..3224941fec38 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "bcpearce";
   domain = "gtfs_realtime";
-  version = "0.4.12";
+  version = "0.4.13";
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "homeassistant-gtfs-realtime";
     tag = version;
-    hash = "sha256-mIiu8uaFpEQEPGrRT2ykWe+Rj5NoDkN6OhbBEpWjsRg=";
+    hash = "sha256-KGhUDflAiUJGHFEIwrwjCmroLs81a6G+fr/EdYCT9cQ=";
   };
 
   dependencies = [ gtfs-station-stop ];
