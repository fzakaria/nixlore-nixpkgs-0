From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] harper: 3.0.0 -> 3.1.0
Date: Sat, 07 Nov 2026 08:14:41 +0000
Message-ID: <584328.patch.e5cea2eb79c3@nixpkgs.nixlore.dev>
In-Reply-To: <584328@nixpkgs.nixlore.dev>
References: <584328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584328/commits/e5cea2eb79c32e4d0c455b1dde37705c6e8bcb42
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Automattic/harper/releases/tag/v3.1.0
Diff: https://github.com/Automattic/harper/compare/v3.0.0...v3.1.0
---
 .../vscode/extensions/elijah-potter.harper/default.nix      | 2 +-
 pkgs/by-name/ha/harper/package.nix                          | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
index c74545f09b42..5393dbd6f5d1 100644
--- a/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/elijah-potter.harper/default.nix
@@ -18,7 +18,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     # it does not matter which binary is fetched. Using only a single
     # hash makes this easier to maintain.
     arch = "linux-x64";
-    hash = "sha256-d+/DLVCEHeF4W+GjSGqTZouXYZqMNRWqbdHwbB3Tm4c=";
+    hash = "sha256-u6/+s52s85imsJxNMMV22uKNz9/hDAM/9Tmf8FQmDms=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ha/harper/package.nix b/pkgs/by-name/ha/harper/package.nix
index 4856b3ad3d8b..f3e4c31946f8 100644
--- a/pkgs/by-name/ha/harper/package.nix
+++ b/pkgs/by-name/ha/harper/package.nix
@@ -11,17 +11,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "harper";
-  version = "3.0.0";
+  version = "3.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Automattic";
     repo = "harper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-7KUSvmgGIGWJHwZTCewZf/lADYK3pzriFdV24eDjbn0=";
+    hash = "sha256-iwG7MO8LEJAaeEBwzpO47+GqBYu7uF8/5aWJwXEgf/I=";
   };
 
-  cargoHash = "sha256-Xj6xYlfg48V/5TEgZr9FpjKAYxzNsTrFUHoaQXIkt1w=";
+  cargoHash = "sha256-WRagmxLhgOzC07mW6VoySgLOgj7sLmjgmob5UGolC6Y=";
 
   cargoBuildFlags = [
     "--package=harper-cli"
