From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.flightradar24: 2.5.0 -> 2.6.0
Date: Thu, 19 Nov 2026 18:04:27 +0000
Message-ID: <590541.patch.ab26df0b4781@nixpkgs.nixlore.dev>
In-Reply-To: <590541@nixpkgs.nixlore.dev>
References: <590541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590541/commits/ab26df0b47813d536a88b254acb67e652f21b401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AlexandrErohin/home-assistant-flightradar24/compare/v2.5.0...v2.6.0

Changelog: https://github.com/AlexandrErohin/home-assistant-flightradar24/releases/tag/v2.6.0
---
 .../custom-components/flightradar24/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
index 47e9b5614bc5..2043352bd1f0 100644
--- a/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/flightradar24/package.nix
@@ -12,13 +12,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "AlexandrErohin";
   domain = "flightradar24";
-  version = "2.5.0";
+  version = "2.6.0";
 
   src = fetchFromGitHub {
     owner = "AlexandrErohin";
     repo = "home-assistant-flightradar24";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5FJngWHghZW8xvL6ZkkEJDqHVLHGgHUG/gappayuEsE=";
+    hash = "sha256-4tFzzNoh6iFfAqp+MEqYa7wMFvDGK6eiLQGjU/NSuXM=";
   };
 
   ignoreVersionRequirement = [
