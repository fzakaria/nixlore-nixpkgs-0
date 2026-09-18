From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/24] home-assistant-custom-components.garmin_connect: 3.0.16 -> 3.0.18
Date: Fri, 18 Sep 2026 23:38:03 +0000
Message-ID: <564747.patch.922e66155ce9@nixpkgs.nixlore.dev>
In-Reply-To: <564747@nixpkgs.nixlore.dev>
References: <564747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564747/commits/922e66155ce916ef00e1d6e7df289cd30c07ab68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/home-assistant-garmin_connect/compare/3.0.16...3.0.18

Changelog: https://github.com/cyberjunky/home-assistant-garmin_connect/releases/tag/3.0.18
---
 .../custom-components/garmin_connect/package.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
index e92880a31426..98e9755a450d 100644
--- a/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/garmin_connect/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "cyberjunky";
   domain = "garmin_connect";
-  version = "3.0.16";
+  version = "3.0.18";
 
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "home-assistant-garmin_connect";
     tag = version;
-    hash = "sha256-GHwGogWAlugqWMndJ1C/UaYITy+hrOF+G5rKW5OXNEI=";
+    hash = "sha256-76i6HdKdDxQq6kMPBkdTsfg+r3oCBd4X3WyQzdwi4+k=";
   };
 
   dependencies = [
