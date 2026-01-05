From: "Kevin Rudde" <k.rudde@shopware.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: 0.20.0-Beta -> 0.20.2-Beta
Date: Mon, 05 Jan 2026 07:40:24 +0000
Message-ID: <477062.patch.5a25452a414f@nixpkgs.nixlore.dev>
In-Reply-To: <477062@nixpkgs.nixlore.dev>
References: <477062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477062/commits/5a25452a414f1a25d12255261d30df8e80da2a19
X-GitHub-Login: kevinrudde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ae/aerospace/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index 94174a79570d..7afc40c5d3f5 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -9,7 +9,7 @@
 
 let
   appName = "AeroSpace.app";
-  version = "0.20.0-Beta";
+  version = "0.20.2-Beta";
 in
 stdenv.mkDerivation {
   pname = "aerospace";
@@ -18,7 +18,7 @@ stdenv.mkDerivation {
 
   src = fetchzip {
     url = "https://github.com/nikitabobko/AeroSpace/releases/download/v${version}/AeroSpace-v${version}.zip";
-    sha256 = "sha256-bPcVgTPvskit0/LeqmWoOOnlwwyzPoa48P8Vooaqlig=";
+    sha256 = "sha256-PyWHtM38XPNkkEZ0kACPia0doR46FRpmSoNdsOhU4uw=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
