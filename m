From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rolldown: 1.2.15 -> 1.2.16
Date: Thu, 05 Nov 2026 10:56:35 +0000
Message-ID: <583574.patch.931c869b759b@nixpkgs.nixlore.dev>
In-Reply-To: <583574@nixpkgs.nixlore.dev>
References: <583574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583574/commits/931c869b759b831612dd343f3223d4385057c79b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rolldown/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ro/rolldown/package.nix b/pkgs/by-name/ro/rolldown/package.nix
index beba63595c93..5daf216c0e60 100644
--- a/pkgs/by-name/ro/rolldown/package.nix
+++ b/pkgs/by-name/ro/rolldown/package.nix
@@ -11,7 +11,7 @@
   rustc,
   cmake,
   nix-update-script,
-  version ? "1.2.15",
+  version ? "1.2.16",
 }:
 let
   pnpm = pnpm_10.override { nodejs-slim = nodejs-slim_24; };
@@ -26,13 +26,13 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "rolldown";
     repo = "rolldown";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fGPH+Fxumvw2H45VCum/tbEVf8n3bqWlxn7Iob21C3g=";
+    hash = "sha256-qxyDtCboYr4Jzroe3WC49H5JNUyxRN8JumfIiwfFRnk=";
   };
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "rolldown";
     version = finalAttrs.version;
     src = finalAttrs.src;
-    hash = "sha256-PrMdwMyxly/O5PQGDlP8/albwEKuaylp+UHFrSC9jpc=";
+    hash = "sha256-7Ca/szOK/A/P1buOxTy74/tNTd+6NX61P7i3kZHcS3Q=";
   };
   pnpmDeps = fetchPnpmDeps {
     pname = "rolldown";
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     src = finalAttrs.src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-2zeCf7ALI0+lDCoiOmkXVTtGjx0soMv0xb5QNOj6x4o=";
+    hash = "sha256-HVotO11wNWyOKZBgwds4I+smAn+UsSdd3kvCfBq9CAo=";
   };
 
   # cmake is only needed for Rust build (mimalloc-sys), not for a top-level configure
