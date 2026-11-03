From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.48.0 -> 0.53.1
Date: Tue, 03 Nov 2026 20:26:13 +0000
Message-ID: <582814.patch.3060f5b40a8e@nixpkgs.nixlore.dev>
In-Reply-To: <582814@nixpkgs.nixlore.dev>
References: <582814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582814/commits/3060f5b40a8ec029b25f6e4a4f3e8c4cb165378c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 3c57ac1febfb..d1a9cd9707f6 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -19,18 +19,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.48.0";
+  version = "0.53.1";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-b/US+JEBlL1pmKXa1eKDhHbk0UCnmGN168QiXHVAOrg=";
+    hash = "sha256-wCQyeaq3TJYehI8vlGS6wiXkNgH55QmGWo6vqiKgIxs=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-YzMScZoiqDyQTc3kF4YxdAkqIdhlqQnyYMYop6yZ1zg=";
+  cargoHash = "sha256-bluEoULzXPkInTRMrxdwQI/xK3pIXL0bEbBTZKvffLw=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
