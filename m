From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mediathekview: 14.4.2 -> 14.5.0
Date: Sat, 21 Mar 2026 12:41:30 +0000
Message-ID: <501931.patch.2d6ccc91a020@nixpkgs.nixlore.dev>
In-Reply-To: <501931@nixpkgs.nixlore.dev>
References: <501931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501931/commits/2d6ccc91a0201d26d7d0f221d9cb931d4f7a63e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mediathekview/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mediathekview/package.nix b/pkgs/by-name/me/mediathekview/package.nix
index 4f4ddc4f98c2..b662fed72577 100644
--- a/pkgs/by-name/me/mediathekview/package.nix
+++ b/pkgs/by-name/me/mediathekview/package.nix
@@ -11,11 +11,11 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "14.4.2";
+  version = "14.5.0";
   pname = "mediathekview";
   src = fetchurl {
     url = "https://download.mediathekview.de/stabil/MediathekView-${finalAttrs.version}-linux.tar.gz";
-    sha256 = "sha256-sDZSXYzak2RKQiW1OGpgSvFlkZrttsoOxVqRaodol24=";
+    sha256 = "sha256-IKAxEEZ5hWW6+RPbzsMJccRpiPobdH3Y47gqWb9btC8=";
   };
 
   nativeBuildInputs = [
