From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.53.1 -> 0.55.1
Date: Sun, 15 Nov 2026 19:16:00 +0000
Message-ID: <588707.patch.1a8736a97e0e@nixpkgs.nixlore.dev>
In-Reply-To: <588707@nixpkgs.nixlore.dev>
References: <588707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588707/commits/1a8736a97e0e7d175c9a66849171f3fe788885a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 9d56d8bb7c0a..03337d6981c8 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -21,18 +21,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.53.1";
+  version = "0.55.1";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wCQyeaq3TJYehI8vlGS6wiXkNgH55QmGWo6vqiKgIxs=";
+    hash = "sha256-h0M1ihLgzACZL/nL2stZUUJ8qF8HMxxsEz1IIySQhjc=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-bluEoULzXPkInTRMrxdwQI/xK3pIXL0bEbBTZKvffLw=";
+  cargoHash = "sha256-DLsCtk6WyFNki3Fg6Ti44kjhbs4dtWqKp7cRyhd3hRo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
