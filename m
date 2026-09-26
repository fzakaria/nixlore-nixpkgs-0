From: "Dee Anzorge" <d.anzorge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iaito: remove breakpointHook
Date: Sat, 26 Sep 2026 19:17:11 +0000
Message-ID: <567221.patch.8b3361688d9f@nixpkgs.nixlore.dev>
In-Reply-To: <567221@nixpkgs.nixlore.dev>
References: <567221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567221/commits/8b3361688d9fb9054816be3c0192f07c14e3b4ba
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ia/iaito/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ia/iaito/package.nix b/pkgs/by-name/ia/iaito/package.nix
index 7afcfb5d4d0d..8229e85d6d45 100644
--- a/pkgs/by-name/ia/iaito/package.nix
+++ b/pkgs/by-name/ia/iaito/package.nix
@@ -8,7 +8,6 @@
   qt6Packages,
   radare2,
   xvfb-run,
-  breakpointHook,
   writableTmpDirAsHomeHook,
   stdenv,
 }:
@@ -50,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     qt6Packages.qttools
     qt6Packages.wrapQtAppsHook
-    breakpointHook
   ];
 
   buildInputs = [
