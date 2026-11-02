From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nordvpn: 6.0.1 -> 6.0.2
Date: Mon, 02 Nov 2026 08:56:29 +0000
Message-ID: <582148.patch.2cd1f059f4f1@nixpkgs.nixlore.dev>
In-Reply-To: <582148@nixpkgs.nixlore.dev>
References: <582148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582148/commits/2cd1f059f4f163a11eb2e19f22774c9f2663bfca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/nordvpn/cli.nix     | 2 +-
 pkgs/by-name/no/nordvpn/package.nix | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/no/nordvpn/cli.nix b/pkgs/by-name/no/nordvpn/cli.nix
index df9c85e17188..7e9115d73514 100644
--- a/pkgs/by-name/no/nordvpn/cli.nix
+++ b/pkgs/by-name/no/nordvpn/cli.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     makeWrapper
   ];
 
-  vendorHash = "sha256-dqKpsik9/wlWiJLJaB5bo6cBhkJFT1n6KDfsHq4YGx0=";
+  vendorHash = "sha256-8HgrhVg7ERalBJRPC2+mACOyeG0iXENMc3PaWxsX41Y=";
 
   preBuild = ''
     # redirect AppDataPathStatic (/usr/lib/nordvpn) to $out/bin so that
diff --git a/pkgs/by-name/no/nordvpn/package.nix b/pkgs/by-name/no/nordvpn/package.nix
index 15e6445cafd9..46d3941c267e 100644
--- a/pkgs/by-name/no/nordvpn/package.nix
+++ b/pkgs/by-name/no/nordvpn/package.nix
@@ -7,7 +7,7 @@
   _experimental-update-script-combinators,
 }:
 let
-  version = "6.0.1";
+  version = "6.0.2";
 
   common = {
     inherit version;
@@ -16,7 +16,7 @@ let
       owner = "NordSecurity";
       repo = "nordvpn-linux";
       tag = version;
-      hash = "sha256-FI65+ZrsTYAXYoK5HYFWjyGXZZaajC+HCtROtZno5CM=";
+      hash = "sha256-VrZ9bXSVGlM3HKrrw1dYrhnIm2hB04y4EPXTy5nHhKM=";
     };
 
     # rec so that changelog can reference homepage
