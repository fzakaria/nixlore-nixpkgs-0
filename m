From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] home-assistant-custom-components.volkswagencarnet: 5.1.7 -> 5.1.9
Date: Mon, 01 Dec 2025 20:18:13 +0000
Message-ID: <466936.patch.fdea717a6f7c@nixpkgs.nixlore.dev>
In-Reply-To: <466936@nixpkgs.nixlore.dev>
References: <466936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466936/commits/fdea717a6f7ce7212b018b0e5ae7c6993f7e2284
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robinostlund/homeassistant-volkswagencarnet/compare/v5.1.7...v5.2.0

Changelog: https://github.com/robinostlund/homeassistant-volkswagencarnet/releases/tag/v5.2.0
---
 .../custom-components/volkswagencarnet/package.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
index 3ec638f64bef..3f287955fb3d 100644
--- a/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/volkswagencarnet/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent rec {
   owner = "robinostlund";
   domain = "volkswagencarnet";
-  version = "5.1.7";
+  version = "5.2.0";
 
   src = fetchFromGitHub {
     owner = "robinostlund";
     repo = "homeassistant-volkswagencarnet";
     tag = "v${version}";
-    hash = "sha256-c3fj15TUboX/HRBLb3EENBkZIwluza8Q6MKbU4+BB/E=";
+    hash = "sha256-NAWE489MUyXwRtW7rOGOEz9BFF+BwqS0MWNYtunfOIo=";
   };
 
   dependencies = [ volkswagencarnet ];
