From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] home-assistant-custom-components.opensprinkler: 1.5.6 -> 1.6.1
Date: Wed, 05 Aug 2026 17:38:31 +0000
Message-ID: <549606.patch.dcc8476de46e@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/dcc8476de46e1f51a5d07dc845c92657d2ab9074
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinteo/hass-opensprinkler/compare/v1.5.6...v1.6.1

Changelog: https://github.com/vinteo/hass-opensprinkler/releases/tag/v1.6.1
---
 .../custom-components/opensprinkler/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
index ec852a49e1dc..9c01bd2f982c 100644
--- a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "vinteo";
   domain = "opensprinkler";
-  version = "1.5.6";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "hass-opensprinkler";
     tag = "v${version}";
-    hash = "sha256-/aekP1HEyKGhIJZ8TV+gHb/2g9UWbkkep2Qk2x4/Ghk=";
+    hash = "sha256-XpiT9C0SkgQBDML62D4SbRRFaqefVdGORbYGZLlyFZk=";
   };
 
   dependencies = [
