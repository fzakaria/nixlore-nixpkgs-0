From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] recomplauncher-unwrapped: 0.90.0-beta.68 -> 0.90.0-beta.69
Date: Sat, 28 Nov 2026 01:34:55 +0000
Message-ID: <594418.patch.187d738d8c6a@nixpkgs.nixlore.dev>
In-Reply-To: <594418@nixpkgs.nixlore.dev>
References: <594418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594418/commits/187d738d8c6ace1e2ab6b5131007c28b8280fc64
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/elripalda/RecompLauncher/releases/tag/v0.90.0-beta.69
Diff: https://github.com/elripalda/RecompLauncher/compare/v0.90.0-beta.68...v0.90.0-beta.69
---
 pkgs/by-name/re/recomplauncher-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
index 9eb9eee5a4bb..423f9f1c34d8 100644
--- a/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
+++ b/pkgs/by-name/re/recomplauncher-unwrapped/package.nix
@@ -24,7 +24,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "recomplauncher-unwrapped";
-  version = "0.90.0-beta.68";
+  version = "0.90.0-beta.69";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "elripalda";
     repo = "RecompLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bTlrD9vQP7ukoLUhee5MY4b8Bqo+6iy8MlbwAE6yCmM=";
+    hash = "sha256-LDCm94rQr680UyFjsBwY/sRSrQLq+ZI2KgyaAAho8XQ=";
   };
 
   patches = [
@@ -84,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-Aa0FleW/1DQTfclQBO+tLruX6H6r4qCf30Z2L/ABfPs=";
+  cargoHash = "sha256-JiWxrygAAlNhK3rwSuPPHCbQBLiT5NbLBAP8Erz+gOI=";
 
   # gamefiles test runs lsof on macOS
   nativeCheckInputs = [
