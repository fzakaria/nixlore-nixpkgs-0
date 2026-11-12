From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_trayscale:_0.18.9_=E2=86=92_0.19.0?=
Date: Thu, 12 Nov 2026 02:13:38 +0000
Message-ID: <586993.patch.b665e51b4817@nixpkgs.nixlore.dev>
In-Reply-To: <586993@nixpkgs.nixlore.dev>
References: <586993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586993/commits/b665e51b4817985c5dfae7f8fc9c3ee74e594a68
X-GitHub-Login: ncaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 38fafd9cd2300174705c3c6c168b390111fc1a07)
---
 pkgs/by-name/tr/trayscale/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/trayscale/package.nix b/pkgs/by-name/tr/trayscale/package.nix
index f02a2fa0621a..8690a31a6b90 100644
--- a/pkgs/by-name/tr/trayscale/package.nix
+++ b/pkgs/by-name/tr/trayscale/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGoModule,
+  buildGo127Module,
   fetchFromGitHub,
   pkg-config,
   wrapGAppsHook4,
@@ -12,18 +12,18 @@
   desktopToDarwinBundle,
 }:
 
-buildGoModule (finalAttrs: {
+buildGo127Module (finalAttrs: {
   pname = "trayscale";
-  version = "0.18.9";
+  version = "0.19.0";
 
   src = fetchFromGitHub {
     owner = "DeedleFake";
     repo = "trayscale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MPKOxU3b+i85Y5xaCYWzy7fLWi3K9rN7yPtaUv7fsEU=";
+    hash = "sha256-I/HBbw/sRU8nL0Yp2ZA0QVo/0rvLwhdPeTigWfsusZE=";
   };
 
-  vendorHash = "sha256-G53kmNrTXhHCT5Axb/h9Mkbz/S2mScxnYjn07fBT2Lc=";
+  vendorHash = "sha256-sSYyEWSHKhmERmXJFUIRnTxvtwthyUnTl/SUqW0q52w=";
 
   subPackages = [ "cmd/trayscale" ];
 
