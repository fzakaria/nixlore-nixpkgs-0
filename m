From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.mass-queue: 0.10.3 -> 0.10.4
Date: Thu, 27 Aug 2026 20:29:07 +0000
Message-ID: <557157.patch.8211cca3bebb@nixpkgs.nixlore.dev>
In-Reply-To: <557157@nixpkgs.nixlore.dev>
References: <557157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557157/commits/8211cca3bebb5dd5b49fad1ef0dc47ebbc856c16
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/droans/mass_queue/compare/v0.10.3...v0.10.4

Changelog: https://github.com/droans/mass_queue/releases/tag/v0.10.4
---
 .../home-assistant/custom-components/mass-queue/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
index 1f168cc16445..566ad168663d 100644
--- a/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/mass-queue/package.nix
@@ -9,13 +9,13 @@
 buildHomeAssistantComponent rec {
   owner = "droans";
   domain = "mass_queue";
-  version = "0.10.3";
+  version = "0.10.4";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "mass_queue";
-    tag = version;
-    hash = "sha256-x64R6h66nXUdaI14W57QRMkR8Xid1oqQ6WFrdWuwR7Y=";
+    tag = "v${version}";
+    hash = "sha256-VLX32fDcqnwYqbcHUPNtfjPgw0grxNSbUjkMce4pKDA=";
   };
 
   dependencies = [
