From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scopehal-apps: 0.2.2 -> 0.3
Date: Sun, 27 Sep 2026 01:08:12 +0000
Message-ID: <567308.patch.12e98d5c1aa4@nixpkgs.nixlore.dev>
In-Reply-To: <567308@nixpkgs.nixlore.dev>
References: <567308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567308/commits/12e98d5c1aa488266e212fbdcee03b1632c4f7ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scopehal-apps/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sc/scopehal-apps/package.nix b/pkgs/by-name/sc/scopehal-apps/package.nix
index f0d13037e83e..c4c2579d20af 100644
--- a/pkgs/by-name/sc/scopehal-apps/package.nix
+++ b/pkgs/by-name/sc/scopehal-apps/package.nix
@@ -28,7 +28,7 @@
 }:
 
 let
-  version = "0.2.2";
+  version = "0.3";
 in
 stdenv.mkDerivation {
   pname = "scopehal-apps";
@@ -38,7 +38,7 @@ stdenv.mkDerivation {
     owner = "ngscopeclient";
     repo = "scopehal-apps";
     tag = "v${version}";
-    hash = "sha256-LhkhSuoj6lHz3zB4U37qDkMxfV1UktIjwJvwbVGKDDM=";
+    hash = "sha256-zA1kRGEMM/71PAH0vfy7OdJHf80eSPXW9T9H8kb30n0=";
     fetchSubmodules = true;
   };
 
