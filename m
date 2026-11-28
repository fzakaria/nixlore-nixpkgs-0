From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] home-assistant-custom-components.philips-sonicare-ble: 0.36.0 -> 0.37.0b1
Date: Sat, 28 Nov 2026 16:47:10 +0000
Message-ID: <594630.patch.0ac4f8daf796@nixpkgs.nixlore.dev>
In-Reply-To: <594630@nixpkgs.nixlore.dev>
References: <594630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594630/commits/0ac4f8daf796a12ca5727fd64db9844c05c9c297
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../custom-components/philips-sonicare-ble/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
index 9e2fccf0000b..8160ead7cae1 100644
--- a/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
+++ b/pkgs/servers/home-assistant/custom-components/philips-sonicare-ble/package.nix
@@ -10,13 +10,13 @@
 buildHomeAssistantComponent (finalAttrs: {
   owner = "mtheli";
   domain = "philips_sonicare_ble";
-  version = "0.36.0";
+  version = "0.37.0b1";
 
   src = fetchFromGitHub {
     inherit (finalAttrs) owner;
     repo = "philips_sonicare_ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-l/O0e8EyfCwSwTGzl14v0GlMksDera0uiHTyJcrzMqs=";
+    hash = "sha256-Cgojw5DYZgUPHWvaS9L/EcPTRblpSkJZ5zSrKD9wYMY=";
   };
 
   nativeCheckInputs = [
