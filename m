From: "Otavio Salvador" <otavio@ossystems.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] whisrs: 0.2.1 -> 0.2.3
Date: Tue, 01 Dec 2026 23:28:58 +0000
Message-ID: <596335.patch.cdeb87106d40@nixpkgs.nixlore.dev>
In-Reply-To: <596335@nixpkgs.nixlore.dev>
References: <596335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596335/commits/cdeb87106d40e08cacba2c328d47fc1d2d545643
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/y0sif/whisrs/compare/v0.2.1...v0.2.3
Release notes:
- https://github.com/y0sif/whisrs/releases/tag/v0.2.2
- https://github.com/y0sif/whisrs/releases/tag/v0.2.3

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit 119eb30a31c2b9844d4f327bbd05ff0a810ef8eb)
---
 pkgs/by-name/wh/whisrs/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wh/whisrs/package.nix b/pkgs/by-name/wh/whisrs/package.nix
index 042a80f6eb86..f2df3883c12e 100644
--- a/pkgs/by-name/wh/whisrs/package.nix
+++ b/pkgs/by-name/wh/whisrs/package.nix
@@ -18,7 +18,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "whisrs";
-  version = "0.2.1";
+  version = "0.2.3";
 
   __structuredAttrs = true;
 
@@ -26,10 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "y0sif";
     repo = "whisrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m1IAzPE9+lUFDUrcYEUjbpnswBhGm64G/8F7LmR9OnY=";
+    hash = "sha256-66QvyoFIEbU9iNqJMzvb+Pnt8cvgY1ViNI7nuxukdCk=";
   };
 
-  cargoHash = "sha256-o7t4PjYnMeSGNbwy/i8x7f2SpIB0eZ6Wq27uW+RBqCI=";
+  cargoHash = "sha256-fAKjGQUKnYQGL07jHCNqkHXHDInY1xAjAuUAXmFFfaw=";
 
   nativeBuildInputs = [
     cmake
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Voice-to-text dictation daemon that types transcriptions into the focused window";
+    description = "Voice tool for the Linux desktop: dictation, read-aloud, meeting transcription and voice-driven LLM commands";
     homepage = "https://github.com/y0sif/whisrs";
     license = with lib.licenses; [
       mit
