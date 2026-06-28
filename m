From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] voicevox: pnpm_10_29_2 -> pnpm_10
Date: Sun, 28 Jun 2026 14:53:55 +0000
Message-ID: <536330.patch.7256bf9d6c15@nixpkgs.nixlore.dev>
In-Reply-To: <536330@nixpkgs.nixlore.dev>
References: <536330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536330/commits/7256bf9d6c15d0cbf0c80f509733a15328de05f4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 50fb927b0d1a9f16fc254627e6f22ba8d5605ba2)
---
 pkgs/by-name/vo/voicevox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vo/voicevox/package.nix b/pkgs/by-name/vo/voicevox/package.nix
index 49346e310642..d7c8ff60d7aa 100644
--- a/pkgs/by-name/vo/voicevox/package.nix
+++ b/pkgs/by-name/vo/voicevox/package.nix
@@ -13,7 +13,7 @@
   nodejs,
   fetchPnpmDeps,
   pnpmConfigHook,
-  pnpm_10_29_2,
+  pnpm_10,
 
   _7zz,
   electron,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
       postPatch
       ;
 
-    pnpm = pnpm_10_29_2;
+    pnpm = pnpm_10;
 
     # let's just be safe and add these explicitly to nativeBuildInputs
     # even though the fetcher already uses them in its implementation
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     moreutils
     nodejs
     pnpmConfigHook
-    pnpm_10_29_2
+    pnpm_10
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     copyDesktopItems
