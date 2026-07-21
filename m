From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/40] home-assistant-custom-components.tibber_local: 2026.6.2 -> 2026.7.0
Date: Tue, 21 Jul 2026 19:09:57 +0000
Message-ID: <544312.patch.ce15d8fe5815@nixpkgs.nixlore.dev>
In-Reply-To: <544312@nixpkgs.nixlore.dev>
References: <544312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544312/commits/ce15d8fe581557eee6496c87cefde1041dee2ca2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/marq24/ha-tibber-pulse-local/compare/2026.6.2...2026.7.0

Changelog: https://github.com/marq24/ha-tibber-pulse-local/releases/tag/2026.7.0
---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index 1268d9cc704f..c9b0e252a82b 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.6.2";
+  version = "2026.7.0";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-Mssjizh9DcA6fldwl6QmmgG8aOVwvF5d0akqrkArM5g=";
+    hash = "sha256-CPOWh/BClQASyMwarR7a/QHtPkvjHN19oXl6j46wFmk=";
   };
 
   dependencies = [
