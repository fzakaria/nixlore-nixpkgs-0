From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/37] home-assistant-custom-components.opensprinkler: 2.2.0 -> 2.2.3
Date: Fri, 16 Oct 2026 21:02:09 +0000
Message-ID: <574983.patch.1ad25c8ff2b7@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/1ad25c8ff2b7d8cf6512bc1d348e188421bb6009
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vinteo/hass-opensprinkler/compare/v2.2.0...v2.2.3

Changelog: https://github.com/vinteo/hass-opensprinkler/releases/tag/v2.2.3
---
 .../custom-components/opensprinkler/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
index 926269f26cad..289aeb5e34ae 100644
--- a/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/opensprinkler/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "vinteo";
   domain = "opensprinkler";
-  version = "2.2.0";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "vinteo";
     repo = "hass-opensprinkler";
     tag = "v${version}";
-    hash = "sha256-zpeFccpspWddcAkUvP659Ch38U79RwiWi6KiOyqbRII=";
+    hash = "sha256-F4NB6EEvy21VGhZn1jxT1h7IpQqKfgRmZ+9ti7S8B/c=";
   };
 
   dependencies = [
