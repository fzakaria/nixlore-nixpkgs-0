From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.adaptive_lighting: 1.32.0 -> 1.34.1
Date: Thu, 10 Dec 2026 22:10:38 +0000
Message-ID: <600522.patch.6c152410c236@nixpkgs.nixlore.dev>
In-Reply-To: <600522@nixpkgs.nixlore.dev>
References: <600522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600522/commits/6c152410c23632c20853abb6383d64a27aabadab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/adaptive_lighting/package.nix      | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
index 323aadf82dfb..aa1e069491eb 100644
--- a/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/adaptive_lighting/package.nix
@@ -2,25 +2,20 @@
   lib,
   fetchFromGitHub,
   buildHomeAssistantComponent,
-  ulid-transform,
 }:
 
 buildHomeAssistantComponent rec {
   owner = "basnijholt";
   domain = "adaptive_lighting";
-  version = "1.32.0";
+  version = "1.34.1";
 
   src = fetchFromGitHub {
     owner = "basnijholt";
     repo = "adaptive-lighting";
     tag = "v${version}";
-    hash = "sha256-+MO9wl4nu/yJ7Lyt1kf/thGcjNjR17cPkFAYZqfVzQ8=";
+    hash = "sha256-nQI6LDPK8BWzm+3Id6SPdfWhIniSgSTZBj2oHGgpVq0=";
   };
 
-  dependencies = [
-    ulid-transform
-  ];
-
   meta = {
     changelog = "https://github.com/basnijholt/adaptive-lighting/releases/tag/${src.tag}";
     description = "Home Assistant Adaptive Lighting Plugin - Sun Synchronized Lighting";
