From: "Tnixc" <tnixxc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shottr: 1.8.1 -> 1.9
Date: Wed, 26 Nov 2025 00:19:06 +0000
Message-ID: <465103.patch.501f9106c906@nixpkgs.nixlore.dev>
In-Reply-To: <465103@nixpkgs.nixlore.dev>
References: <465103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465103/commits/501f9106c906be4d18c1babe03a21ce4fc91385a
X-GitHub-Login: enocla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://shottr.cc/newversion.html
---
 pkgs/by-name/sh/shottr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shottr/package.nix b/pkgs/by-name/sh/shottr/package.nix
index 4ddc1438fe31..e3fe73ed5427 100644
--- a/pkgs/by-name/sh/shottr/package.nix
+++ b/pkgs/by-name/sh/shottr/package.nix
@@ -12,11 +12,11 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "shottr";
-  version = "1.8.1";
+  version = "1.9";
 
   src = fetchurl {
     url = "https://shottr.cc/dl/Shottr-${finalAttrs.version}.dmg";
-    hash = "sha256-I3LNLuhIRdjKDn79HWRK2B/tVsV+1aGt/aY442y3r2I=";
+    hash = "sha256-Zk2VAjQGx/qH2IwUmgMC+4q0O7Sq3zx/epvJpER4BbA=";
   };
 
   nativeBuildInputs = [ undmg ];
