From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.47.0 -> 0.48.0
Date: Thu, 22 Oct 2026 14:56:16 +0000
Message-ID: <577409.patch.5de0794b7380@nixpkgs.nixlore.dev>
In-Reply-To: <577409@nixpkgs.nixlore.dev>
References: <577409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577409/commits/5de0794b7380e132fa981ee6beaec8b635839abb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index 8385ba7f7fb7..3c57ac1febfb 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -19,18 +19,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.47.0";
+  version = "0.48.0";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fN92qNmDzdtPKR7ceZEq09hAF+JF6pScl9Ifas1g2rs=";
+    hash = "sha256-b/US+JEBlL1pmKXa1eKDhHbk0UCnmGN168QiXHVAOrg=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-awVXhDDm6BaBEWxgBZlHHFILFgO2r6YF+Kcu9wV3hxs=";
+  cargoHash = "sha256-YzMScZoiqDyQTc3kF4YxdAkqIdhlqQnyYMYop6yZ1zg=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
