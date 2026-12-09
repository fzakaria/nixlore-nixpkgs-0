From: "eyduh" <eyduh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update package.nix
Date: Wed, 09 Dec 2026 10:47:37 +0000
Message-ID: <599781.patch.785b691f06ae@nixpkgs.nixlore.dev>
In-Reply-To: <599781@nixpkgs.nixlore.dev>
References: <599781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599781/commits/785b691f06ae40db5ee792b4464f450860a20fd8
X-GitHub-Login: eyduh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package's download url has changed to not include the version string. The version string on the downloaded zip has also changed.
---
 pkgs/by-name/mi/mixing-station/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mixing-station/package.nix b/pkgs/by-name/mi/mixing-station/package.nix
index 04130dd3ee01..8d8d0ae0c0df 100644
--- a/pkgs/by-name/mi/mixing-station/package.nix
+++ b/pkgs/by-name/mi/mixing-station/package.nix
@@ -22,11 +22,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "mixing-station";
-  version = "3.2.1";
+  version = "3.2.4_797";
 
   src = fetchzip {
-    url = "https://mixingstation.app/backend/api/web/download/archive/mixing-station-pc/update/${finalAttrs.version}";
-    name = "mixing-station-${finalAttrs.version}.zip";
+    url = "https://mixingstation.app/backend/api/web/download/update/mixing-station-pc/release";
+    name = "mixing-station-pc-${finalAttrs.version}.zip";
     extension = "zip";
     hash = "sha256-HxP6m/nF2Sc0Im3fZutrWwUu36RVFjX7xPps7WT7s2Q=";
     stripRoot = false;
