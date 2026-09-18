From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] home-assistant-custom-components.gtfs-realtime: 0.4.9 -> 0.4.10
Date: Fri, 18 Sep 2026 23:38:04 +0000
Message-ID: <564747.patch.fbb2ac5b9485@nixpkgs.nixlore.dev>
In-Reply-To: <564747@nixpkgs.nixlore.dev>
References: <564747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564747/commits/fbb2ac5b9485fcf5335bac679f3ff0c42982d938
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bcpearce/homeassistant-gtfs-realtime/compare/0.4.9...0.4.10

Changelog: https://github.com/bcpearce/homeassistant-gtfs-realtime/releases/tag/0.4.10
---
 .../custom-components/gtfs-realtime/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
index d6c19559c7cb..4686707f8227 100644
--- a/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/gtfs-realtime/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent rec {
   owner = "bcpearce";
   domain = "gtfs_realtime";
-  version = "0.4.9";
+  version = "0.4.10";
 
   src = fetchFromGitHub {
     owner = "bcpearce";
     repo = "homeassistant-gtfs-realtime";
     tag = version;
-    hash = "sha256-a9ZL5NQvmMi58rfTG3REDpYAkg8Y4PmeYn/brBz5K3U=";
+    hash = "sha256-XKQsHN9gnVrRT+SFJMPU+qO2KCApgmkDB1PKW2PJeNg=";
   };
 
   dependencies = [ gtfs-station-stop ];
