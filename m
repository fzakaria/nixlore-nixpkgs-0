From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 77/93] home-assistant-custom-components.solarman: 25.08.16 -> 26.01.31
Date: Wed, 02 Sep 2026 20:40:36 +0000
Message-ID: <559280.patch.da139973ebb6@nixpkgs.nixlore.dev>
In-Reply-To: <559280@nixpkgs.nixlore.dev>
References: <559280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559280/commits/da139973ebb646d6687d40ea69f3105bd843c6d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/davidrapan/ha-solarman/compare/v25.08.16...v26.01.31

Changelog: https://github.com/davidrapan/ha-solarman/releases/tag/26.01.31
---
 .../home-assistant/custom-components/solarman/package.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/solarman/package.nix b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
index cc8d5d970930..cf8a710adfdd 100644
--- a/pkgs/servers/home-assistant/custom-components/solarman/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/solarman/package.nix
@@ -11,13 +11,13 @@
 buildHomeAssistantComponent rec {
   owner = "davidrapan";
   domain = "solarman";
-  version = "25.08.16";
+  version = "26.01.31";
 
   src = fetchFromGitHub {
     owner = "davidrapan";
     repo = "ha-solarman";
     tag = "v${version}";
-    hash = "sha256-SsUObH3g3i9xQ4JvRDcCm1Fg2giH+MN3rC3NMPYO5m0=";
+    hash = "sha256-FgxSS0PEgBoSbEFbHo2VTHT55tzkBKzfhuiniQFP4hs=";
   };
 
   dependencies = [
