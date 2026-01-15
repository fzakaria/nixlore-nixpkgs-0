From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] dioxus-cli: remove nix-update-script
Date: Thu, 15 Jan 2026 15:35:55 +0000
Message-ID: <480399.patch.7b33f0e23d04@nixpkgs.nixlore.dev>
In-Reply-To: <480399@nixpkgs.nixlore.dev>
References: <480399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480399/commits/7b33f0e23d04ad13b7e123b680c3cf8a0806b58c
X-GitHub-Login: FrostCoreAlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 8fd13fc71bc1d191d1419168183661d4d5dce391)
---
 pkgs/by-name/di/dioxus-cli/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index 274af1d1bc27..d3be3f661a3d 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -8,7 +8,6 @@
   rustfmt,
   makeWrapper,
   wasm-bindgen-cli_0_2_106,
-  nix-update-script,
   testers,
   dioxus-cli,
   withTelemetry ? false,
@@ -56,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   passthru = {
-    updateScript = nix-update-script { };
     tests = {
       version = testers.testVersion {
         package = dioxus-cli;
