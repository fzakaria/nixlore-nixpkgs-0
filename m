From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apriltag: drop GTK2 support from opencv4
Date: Fri, 24 Jul 2026 03:04:46 +0000
Message-ID: <545102.patch.3cc7f6670bdd@nixpkgs.nixlore.dev>
In-Reply-To: <545102@nixpkgs.nixlore.dev>
References: <545102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545102/commits/3cc7f6670bddcbd69dc2dfa43531696dfbe56436
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apriltag/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ap/apriltag/package.nix b/pkgs/by-name/ap/apriltag/package.nix
index 6438f8e3bac8..b8f302fe1d56 100644
--- a/pkgs/by-name/ap/apriltag/package.nix
+++ b/pkgs/by-name/ap/apriltag/package.nix
@@ -9,7 +9,6 @@
 
 let
   opencv4WithGtk = python3Packages.opencv4.override {
-    enableGtk2 = true; # For GTK2 support
     enableGtk3 = true; # For GTK3 support
   };
 in
