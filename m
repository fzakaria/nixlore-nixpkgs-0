From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.2.16 -> 1.3.2
Date: Tue, 17 Nov 2026 10:21:02 +0000
Message-ID: <589444.patch.a37a93f76643@nixpkgs.nixlore.dev>
In-Reply-To: <589444@nixpkgs.nixlore.dev>
References: <589444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589444/commits/a37a93f766435913a60fd307d53816c47f149c7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index 5daf216c0e60..c47cbc9e9cbf 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.2.16",
+  version ? "1.3.2",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qxyDtCboYr4Jzroe3WC49H5JNUyxRN8JumfIiwfFRnk=";
+    hash = "sha256-/nY2SCvD2M/gEO8v3JmQSrq60BXZV73a3ulNF1ZVygM=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-7Ca/szOK/A/P1buOxTy74/tNTd+6NX61P7i3kZHcS3Q=";
+    hash = "sha256-w/U8xCImFFYujDx4EFzupN/xkGGok5ClPPOtrwFXXH8=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-HVotO11wNWyOKZBgwds4I+smAn+UsSdd3kvCfBq9CAo=";
+    hash = "sha256-V+lepScmH44jW7lH3tR+ufEwBeapmFeNmEBmyakZscU=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
