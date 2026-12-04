From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] halo: 2.27.3 -> 2.27.4
Date: Fri, 04 Dec 2026 20:34:34 +0000
Message-ID: <597642.patch.aef7e83fd875@nixpkgs.nixlore.dev>
In-Reply-To: <597642@nixpkgs.nixlore.dev>
References: <597642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597642/commits/aef7e83fd87535b2394284a853911306b6047957
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/halo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/halo/package.nix b/pkgs/by-name/ha/halo/package.nix
index 3a493f1fd5a3..d0e47cedd4d2 100644
--- a/pkgs/by-name/ha/halo/package.nix
+++ b/pkgs/by-name/ha/halo/package.nix
@@ -8,10 +8,10 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "halo";
-  version = "2.27.3";
+  version = "2.27.4";
   src = fetchurl {
     url = "https://github.com/halo-dev/halo/releases/download/v${finalAttrs.version}/halo-${finalAttrs.version}.jar";
-    hash = "sha256-guqBzdEFN3DIkypdybHsksddgHitz+Quw3C/yYSGpRo=";
+    hash = "sha256-7g8ShMPbJ9CbeXcDX7Cotch4q6RuH5AXJ8fdz9gKA9w=";
   };
 
   nativeBuildInputs = [
