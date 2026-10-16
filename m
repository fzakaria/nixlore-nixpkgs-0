From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/37] home-assistant-custom-components.garmin_connect: 3.0.19 -> 3.0.20
Date: Fri, 16 Oct 2026 21:02:02 +0000
Message-ID: <574983.patch.c4d4169f37f8@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/c4d4169f37f88f049ec6f00188effc1785631c98
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/home-assistant-garmin_connect/compare/3.0.19...3.0.20

Changelog: https://github.com/cyberjunky/home-assistant-garmin_connect/releases/tag/3.0.20
---
 .../custom-components/garmin_connect/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
index 13acb4c5e874..ad94e19e5c74 100644
--- a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "garmin_connect";
-  version = "3.0.19";
+  version = "3.0.20";
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "home-assistant-garmin_connect";
     tag = version;
-    hash = "sha256-Z8pUPbcWrsb7SxItV9rwfnLtcudVPN0haKMhzSctO6U=";
+    hash = "sha256-x/JMmCKDqJabj3ZMKON4vz4MCGbmv+KLjHCHo31Otyo=";
   };
 
   dependencies = [
