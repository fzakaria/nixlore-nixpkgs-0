From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_crosswords:_0.3.18.1_=E2=86=92_0.3.19.1?=
Date: Wed, 28 Oct 2026 17:53:41 +0000
Message-ID: <580159.patch.fece06b9d107@nixpkgs.nixlore.dev>
In-Reply-To: <580159@nixpkgs.nixlore.dev>
References: <580159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580159/commits/fece06b9d1078af162a32fbb77e0af630a3df522
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also updates libipuz 0.5.5 → 0.5.6.
---
 pkgs/by-name/cr/crosswords/package.nix | 4 ++--
 pkgs/by-name/li/libipuz/package.nix    | 6 +++---
 2 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cr/crosswords/package.nix b/pkgs/by-name/cr/crosswords/package.nix
index abd1b225d4de..a2b07f1ea448 100644
--- a/pkgs/by-name/cr/crosswords/package.nix
+++ b/pkgs/by-name/cr/crosswords/package.nix
@@ -18,7 +18,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "crosswords";
-  version = "0.3.18.1";
+  version = "0.3.19.1";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jrb";
     repo = "crosswords";
     rev = finalAttrs.version;
-    hash = "sha256-d8KwZ06WubqIRq5aPm+W/MfLgNcLP+233gur5pLF/PY=";
+    hash = "sha256-bncC3QXseYMkw3SH+PAqUpXiL0qZy4JASbhFoVvabqA=";
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/li/libipuz/package.nix b/pkgs/by-name/li/libipuz/package.nix
index a7bb22e51311..1d845cc54120 100644
--- a/pkgs/by-name/li/libipuz/package.nix
+++ b/pkgs/by-name/li/libipuz/package.nix
@@ -14,7 +14,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libipuz";
-  version = "0.5.5";
+  version = "0.5.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "jrb";
     repo = "libipuz";
     rev = finalAttrs.version;
-    hash = "sha256-si+cc129oXLzD1o1MFcaxieIw8vPzWP8dbAnd4inF0Y=";
+    hash = "sha256-5V4tbJuDgZ7HLXCnhYvFk2DnWa7ZGUr9WcthGwLjxmU=";
   };
 
   cargoRoot = "libipuz/rust";
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
       version
       cargoRoot
       ;
-    hash = "sha256-NbK++me/tOrl0MyxvyTIK9UWyR0jU3pkJ6c5sNjuY2M=";
+    hash = "sha256-mkhjtgLt5lIuj32QmMcb5/TQZCai7mwLkXvTRcjO/+g=";
   };
 
   nativeBuildInputs = [
