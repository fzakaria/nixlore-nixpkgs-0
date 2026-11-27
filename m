From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.55.1 -> 0.55.3
Date: Fri, 27 Nov 2026 07:25:07 +0000
Message-ID: <593997.patch.423a7ca607d6@nixpkgs.nixlore.dev>
In-Reply-To: <593997@nixpkgs.nixlore.dev>
References: <593997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593997/commits/423a7ca607d6de12d9cd16a8aa859d1c8bd878b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 7d889a202121..fe223a49cd79 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -21,18 +21,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.55.1";
+  version = "0.55.3";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-h0M1ihLgzACZL/nL2stZUUJ8qF8HMxxsEz1IIySQhjc=";
+    hash = "sha256-NoDzzBE31ymloidvM8lmRlfVVnURnTxE3eNMnBY6JZY=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-DLsCtk6WyFNki3Fg6Ti44kjhbs4dtWqKp7cRyhd3hRo=";
+  cargoHash = "sha256-U0cuycQUMZTH8Z5jO1nKk43FdYg9mmYG9qQkOVNOuLo=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
