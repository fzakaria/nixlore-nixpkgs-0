From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.openplantbook: 1.8.0 -> 1.8.1
Date: Mon, 30 Nov 2026 14:19:00 +0000
Message-ID: <595580.patch.6933390ba8b2@nixpkgs.nixlore.dev>
In-Reply-To: <595580@nixpkgs.nixlore.dev>
References: <595580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595580/commits/6933390ba8b23055de42d50f81c029fa997cb620
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/olen/home-assistant-openplantbook/compare/v1.8.0...v1.8.1

Changelog: https://github.com/Olen/home-assistant-openplantbook/releases/tag/v1.8.1
---
 .../custom-components/openplantbook/package.nix               | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
index f222e341bbce..88b51aa5a8d0 100644
--- a/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/openplantbook/package.nix
@@ -13,13 +13,13 @@
 buildHomeAssistantComponent rec {
   owner = "olen";
   domain = "openplantbook";
-  version = "1.8.0";
+  version = "1.8.1";
 
   src = fetchFromGitHub {
     inherit owner;
     repo = "home-assistant-openplantbook";
     tag = "v${version}";
-    hash = "sha256-oEnPIpekFs8b9iOaKIghYN8LI90hcb2kZE0D0C2pL0k=";
+    hash = "sha256-f8boFlQpIoN8DoiCeH6jUWqObH45WqpIJ+wwypAvDcQ=";
   };
 
   ignoreVersionRequirement = [
