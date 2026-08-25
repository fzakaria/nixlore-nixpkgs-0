From: "danielo515" <rdanielo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swipeaerospace: 0.3.1 -> 0.3.3
Date: Tue, 25 Aug 2026 15:25:44 +0000
Message-ID: <556434.patch.91cb610cf437@nixpkgs.nixlore.dev>
In-Reply-To: <556434@nixpkgs.nixlore.dev>
References: <556434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556434/commits/91cb610cf4377678b6d554b9828dd6f122d37c26
X-GitHub-Login: danielo515
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.3.1 predates upstream's AeroSpace 0.21 socket protocol
compatibility fix (MediosZ/SwipeAeroSpace@38c9a4d, released in
0.3.2), so on current AeroSpace releases the swipe gesture is
detected but the workspace switch silently fails.

https://github.com/MediosZ/SwipeAeroSpace/compare/v0.3.1...v0.3.3
---
 pkgs/by-name/sw/swipeaerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swipeaerospace/package.nix b/pkgs/by-name/sw/swipeaerospace/package.nix
index 9566311cf313..2033566e12a9 100644
--- a/pkgs/by-name/sw/swipeaerospace/package.nix
+++ b/pkgs/by-name/sw/swipeaerospace/package.nix
@@ -85,7 +85,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "swipeaerospace";
-  version = "0.3.1";
+  version = "0.3.3";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MediosZ";
     repo = "SwipeAeroSpace";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-468QGWjbRtA9Fml6jjeJZBTCUEp227cQPckqwyLK0dM=";
+    hash = "sha256-lEWbZ/FvxtlY4VnFRk//tDeVrW9+udyJ+hbUsG61jhI=";
   };
 
   # Keep SettingsView unchanged, but open it through a regular WindowGroup.
