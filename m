From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.dwd: 2025.12.1 -> 2026.2.0
Date: Wed, 11 Feb 2026 16:50:48 +0000
Message-ID: <489467.patch.5fdd2495e94a@nixpkgs.nixlore.dev>
In-Reply-To: <489467@nixpkgs.nixlore.dev>
References: <489467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489467/commits/5fdd2495e94a3101c916aad84ddacefe263e51d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/home-assistant/custom-components/dwd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/dwd/package.nix b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
index 91d05c751c7b..18e213de1f2a 100644
--- a/pkgs/servers/home-assistant/custom-components/dwd/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/dwd/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "hg1337";
   domain = "dwd";
-  version = "2025.12.1";
+  version = "2026.2.0";
 
   src = fetchFromGitHub {
     owner = "hg1337";
     repo = "homeassistant-dwd";
     rev = version;
-    hash = "sha256-hhuSVHa0HgIPGXH9LJg5r0OTRrlY5fX1Ec+C8ZeNiPM=";
+    hash = "sha256-dH2TRNInfbZWS0IlNtAsL4Cxg2fCtopgFILUCyNz4NE=";
   };
 
   dependencies = [ defusedxml ];
