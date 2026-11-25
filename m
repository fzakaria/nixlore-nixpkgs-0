From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.35.0 -> 0.36.0
Date: Wed, 25 Nov 2026 12:29:49 +0000
Message-ID: <593030.patch.906e210e5ee7@nixpkgs.nixlore.dev>
In-Reply-To: <593030@nixpkgs.nixlore.dev>
References: <593030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593030/commits/906e210e5ee7e4fb751b28eb0811aa54f2226be7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mtheli/philips_sonicare_ble/compare/v0.35.0...v0.36.0

Changelog: https://github.com/mtheli/philips_sonicare_ble/releases/tag/v0.36.0
(cherry picked from commit 490cabb8b2891d7f70a7406df934c7558e5a5d9b)
---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 974ff426d3f1..9e2fccf0000b 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.35.0";
+  version = "0.36.0";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hzydPQ2qFGWRvCFBTrh+a+mappcxp8+QZHp4xQGkY6o=";
+    hash = "sha256-l/O0e8EyfCwSwTGzl14v0GlMksDera0uiHTyJcrzMqs=";
   };
 
   nativeCheckInputs = [
