From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] forge-mtg: 2.0.14 -> 2.0.15
Date: Fri, 09 Oct 2026 13:05:53 +0000
Message-ID: <572116.patch.7510dbaa6255@nixpkgs.nixlore.dev>
In-Reply-To: <572116@nixpkgs.nixlore.dev>
References: <572116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572116/commits/7510dbaa6255c153c2b8ac74932eb67fa903eb04
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f693f4f4da9d9a8c170c7b2e749b52701d0ae062)
---
 pkgs/by-name/fo/forge-mtg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/forge-mtg/package.nix b/pkgs/by-name/fo/forge-mtg/package.nix
index 9a91695f2336..8dbf399aff69 100644
--- a/pkgs/by-name/fo/forge-mtg/package.nix
+++ b/pkgs/by-name/fo/forge-mtg/package.nix
@@ -16,13 +16,13 @@
 }:
 
 let
-  version = "2.0.14";
+  version = "2.0.15";
 
   src = fetchFromGitHub {
     owner = "Card-Forge";
     repo = "forge";
     rev = "forge-${version}";
-    hash = "sha256-q9gGTbt70xogF6C359xSnyuf0gz/OKjONEXkKghzJkc=";
+    hash = "sha256-7Rq1n2zyzgBeUJnAjPpn1UitcKCeMWFg0p62A9MalaQ=";
   };
 
   # launch4j downloads and runs a native binary during the package phase.
@@ -33,7 +33,7 @@ maven.buildMavenPackage {
   pname = "forge-mtg";
   inherit version src patches;
 
-  mvnHash = "sha256-OmjrAwYzvW8ejR3/bUVQhy05vACVTG19Bznpl1SbaYs=";
+  mvnHash = "sha256-LkrZ1Ufem57dfYpBadQxsdb38kLedGYtJAceMi+jt2w=";
 
   doCheck = false; # Needs a running Xorg
 
