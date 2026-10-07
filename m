From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] home-assistant-custom-components.better_thermostat: 1.9.2 -> 1.9.3
Date: Wed, 07 Oct 2026 16:30:30 +0000
Message-ID: <571402.patch.4e2db0739e36@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/4e2db0739e36eff99845c8f71520186ad37a9ca7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/KartoffelToby/better_thermostat/releases/tag/1.9.3
---
 .../custom-components/better_thermostat/package.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
index 2fd884a549af..3d7a4bdb67ab 100644
--- a/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/better_thermostat/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "KartoffelToby";
   domain = "better_thermostat";
-  version = "1.9.2";
+  version = "1.9.3";
 
   src = fetchFromGitHub {
     owner = "KartoffelToby";
     repo = "better_thermostat";
     tag = version;
-    hash = "sha256-n2U2TRUz7hVUsC0eihWdqyuhtK7uOrKOsS4A1iVxmOk=";
+    hash = "sha256-AXu9VUHwmy1lrSfrP6rmf0xS536gNmG7ou60MLhfKkE=";
   };
 
   dependencies = [
