From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.tibber_local: 2026.10.2 -> 2026.10.3
Date: Tue, 13 Oct 2026 18:49:11 +0000
Message-ID: <573719.patch.7bdea15ddd02@nixpkgs.nixlore.dev>
In-Reply-To: <573719@nixpkgs.nixlore.dev>
References: <573719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573719/commits/7bdea15ddd022d7ba973af47fdbe621d3d37394c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../home-assistant/custom-components/tibber_local/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
index e6a283cf6260..323aaffcdd1c 100644
--- a/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/tibber_local/package.nix
@@ -8,13 +8,13 @@
 buildHomeAssistantComponent rec {
   owner = "marq24";
   domain = "tibber_local";
-  version = "2026.10.2";
+  version = "2026.10.3";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "ha-tibber-pulse-local";
     tag = version;
-    hash = "sha256-t95BWaZ8gpdoR8ktutESE/TZ21XPH2ZX5Q7wIRpUUgY=";
+    hash = "sha256-TP6+rMnoL+egbKmwLz1rUANVdZxa1/tVpJapL68pp18=";
   };
 
   dependencies = [
