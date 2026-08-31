From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setbfree: 0.8.15 -> 0.8.16
Date: Mon, 31 Aug 2026 18:12:17 +0000
Message-ID: <558492.patch.8d76532bb743@nixpkgs.nixlore.dev>
In-Reply-To: <558492@nixpkgs.nixlore.dev>
References: <558492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558492/commits/8d76532bb7434b2884e5a2ff5fb5f8021f0f78e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/setbfree/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/se/setbfree/package.nix b/pkgs/by-name/se/setbfree/package.nix
index acd4ceb86272..d1bf4b561ed7 100644
--- a/pkgs/by-name/se/setbfree/package.nix
+++ b/pkgs/by-name/se/setbfree/package.nix
@@ -15,7 +15,7 @@
   nix-update-script,
 }:
 let
-  version = "0.8.15";
+  version = "0.8.16";
 in
 stdenv.mkDerivation {
   pname = "setbfree";
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
     owner = "pantherb";
     repo = "setBfree";
     rev = "v${version}";
-    hash = "sha256-bF7/M7VQF5OedeDHWO0TssDP1caeOVdbrKHX9KbwlC0=";
+    hash = "sha256-bfmCNoTINFEqGKsnef8+gS8PGTAuogyikL9HzpMjKaI=";
   };
 
   postPatch = ''
