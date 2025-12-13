From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.calendar_export: 0.1.0 -> 0.1.0-unstable-2025-12-13
Date: Sat, 13 Dec 2025 15:20:33 +0000
Message-ID: <470458.patch.2cba6e3a14bc@nixpkgs.nixlore.dev>
In-Reply-To: <470458@nixpkgs.nixlore.dev>
References: <470458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470458/commits/2cba6e3a14bcf13e95e4722f22da6ba1f4674a41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/JosephAbbey/ha_calendar_export/compare/v0.1.0...abe73d46a42aaec11aca19fed7913ceb525ca784
(cherry picked from commit 6f04372d188c3aec4cb5b985edaa66ecd8cefa61)
---
 .../custom-components/calendar_export/package.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
index b63dee9ad998..7e090b453eea 100644
--- a/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/calendar_export/package.nix
@@ -5,16 +5,16 @@
   icalendar,
 }:
 
-buildHomeAssistantComponent rec {
+buildHomeAssistantComponent {
   owner = "JosephAbbey";
   domain = "calendar_export";
-  version = "0.1.0";
+  version = "0.1.0-unstable-2025-12-13";
 
   src = fetchFromGitHub {
     owner = "JosephAbbey";
     repo = "ha_calendar_export";
-    tag = "v${version}";
-    hash = "sha256-ULnkjnBc0oR1CwA+Mz1RnVamEXOKpgd60xryZMkCQwg=";
+    rev = "abe73d46a42aaec11aca19fed7913ceb525ca784";
+    hash = "sha256-x1UXjpFXKU06FDPLbpPx39nwr1o3ZuluWuSNKomS8SU=";
   };
 
   dependencies = [ icalendar ];
