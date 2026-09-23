From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: 7.6.6 -> 7.6.7
Date: Wed, 23 Sep 2026 00:47:13 +0000
Message-ID: <566053.patch.863bfa3797ac@nixpkgs.nixlore.dev>
In-Reply-To: <566053@nixpkgs.nixlore.dev>
References: <566053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566053/commits/863bfa3797ac0b8f20d98e904b3cffb13eefd493
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index a4dd7bc86188..01fe36b6ff01 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -9,11 +9,11 @@
 }:
 let
   pname = "lycheeslicer";
-  version = "7.6.6";
+  version = "7.6.7";
 
   src = fetchurl {
     url = "https://mango-lychee.nyc3.cdn.digitaloceanspaces.com/LycheeSlicer-${version}.AppImage";
-    hash = "sha256-eDMhA8fCD++BYK58t4/2XUlzrhcwtbAuOzRsThQAiVs=";
+    hash = "sha256-XxEvCadqEhldYaru9xX4ND/KJdkZTqRm4Y7aRMJ04ls=";
   };
 
   desktopItem = makeDesktopItem {
