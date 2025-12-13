From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nero-umu: 1.1.4 -> 1.2.0
Date: Sat, 13 Dec 2025 12:13:09 +0000
Message-ID: <470422.patch.49fc9f98a379@nixpkgs.nixlore.dev>
In-Reply-To: <470422@nixpkgs.nixlore.dev>
References: <470422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470422/commits/49fc9f98a379a097e1dc033a391c72c1e6c7ecb7
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/nero-umu/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ne/nero-umu/package.nix b/pkgs/by-name/ne/nero-umu/package.nix
index cbab684f576b..fc5decfd4ed5 100644
--- a/pkgs/by-name/ne/nero-umu/package.nix
+++ b/pkgs/by-name/ne/nero-umu/package.nix
@@ -11,20 +11,19 @@
   icoutils,
   umu-launcher,
   winetricks,
-  curl,
   mangohud,
   gamescope,
   gamemode,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nero-umu";
-  version = "1.1.4";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "SeongGino";
     repo = "Nero-umu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cx2hN5LV7/EOXnn9RfIsj9OmnlM1oMZB7a535/hwTas=";
+    hash = "sha256-dwM9ZRgNBLA16faO68pSnNsfWC4Naom6QRg1RYwXxLA=";
   };
 
   #Replace quazip git submodule with pre-packaged quazip
@@ -51,7 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     icoextract
     icoutils
     winetricks
-    curl
     umu-launcher
     mangohud
     gamescope
