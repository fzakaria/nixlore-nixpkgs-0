From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openplantbook: 1.8.1 -> 2026.12.0
Date: Fri, 04 Dec 2026 14:53:06 +0000
Message-ID: <597529.patch.dff96d80d24f@nixpkgs.nixlore.dev>
In-Reply-To: <597529@nixpkgs.nixlore.dev>
References: <597529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597529/commits/dff96d80d24fed25799d0236cc21d996681abeeb
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olen/home-assistant-openplantbook/compare/v1.8.1...v2026.12.0

Changelog: https://github.com/Olen/home-assistant-openplantbook/releases/tag/v2026.12.0
---
 .../custom-components/openplantbook/package.nix          | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
index 88b51aa5a8d0..a638bf07bdb7 100644
--- a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
@@ -13,20 +13,15 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "openplantbook";
-  version = "1.8.1";
+  version = "2026.12.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-openplantbook";
     tag = "v${version}";
-    hash = "sha256-f8boFlQpIoN8DoiCeH6jUWqObH45WqpIJ+wwypAvDcQ=";
+    hash = "sha256-Aaxb6N8U9YLrPi/BeoHl7G4JyMAucZbUf1sYIKxtsog=";
   };
 
-  ignoreVersionRequirement = [
-    "json-timeseries"
-    "openplantbook-sdk"
-  ];
-
   dependencies = [
     json-timeseries
     openplantbook-sdk
