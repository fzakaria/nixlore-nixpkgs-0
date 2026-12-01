From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.36.0 -> 0.37.0
Date: Tue, 01 Dec 2026 00:00:59 +0000
Message-ID: <595866.patch.6a910ec732e7@nixpkgs.nixlore.dev>
In-Reply-To: <595866@nixpkgs.nixlore.dev>
References: <595866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595866/commits/6a910ec732e7d63dc9a844bca9549557f3f5b56e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.36.0...v0.37.0

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.37.0
---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 9e2fccf0000b..9423168e85d1 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.36.0";
+  version = "0.37.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l/O0e8EyfCwSwTGzl14v0GlMksDera0uiHTyJcrzMqs=";
+    hash = "sha256-WhIcIMvjNgKh4Fiawi00I503QYRHZgyoWVfh6XUXhbg=";
   };
 
   nativeCheckInputs = [
