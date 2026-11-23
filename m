From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] home-assistant-custom-components.philips-sonicare-ble: 0.34.0 -> 0.35.0
Date: Mon, 23 Nov 2026 23:07:48 +0000
Message-ID: <592317.patch.34f24aa8e0fa@nixpkgs.nixlore.dev>
In-Reply-To: <592317@nixpkgs.nixlore.dev>
References: <592317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592317/commits/34f24aa8e0fadd0a72938e893315eb1a52ec99be
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.34.0...v0.35.0

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.35.0
---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 9c0a20534df8..974ff426d3f1 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.34.0";
+  version = "0.35.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2O0McO1eo8gzVR2BskIjFMb5M9WBBkU1TzvI+yonQ+Y=";
+    hash = "sha256-hzydPQ2qFGWRvCFBTrh+a+mappcxp8+QZHp4xQGkY6o=";
   };
 
   nativeCheckInputs = [
