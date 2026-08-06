From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wl-clicker: 0.4 -> 0.5.2
Date: Thu, 06 Aug 2026 20:14:10 +0000
Message-ID: <549977.patch.aacfa6060481@nixpkgs.nixlore.dev>
In-Reply-To: <549977@nixpkgs.nixlore.dev>
References: <549977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549977/commits/aacfa606048183eaddc15f0a7aa5b823ad1465e6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wl/wl-clicker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wl/wl-clicker/package.nix b/pkgs/by-name/wl/wl-clicker/package.nix
index 122a36f5cc88..b6d02dc3bf7e 100644
--- a/pkgs/by-name/wl/wl-clicker/package.nix
+++ b/pkgs/by-name/wl/wl-clicker/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wl-clicker";
-  version = "0.4";
+  version = "0.5.2";
 
   nativeBuildInputs = [ wayland-scanner ];
   buildInputs = [
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "phoneticalb";
     repo = "wl-clicker";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+k3iZOv12WbqpeYbYjIXBIB4mO2DrY1pl+MJn2B+cZA=";
+    hash = "sha256-Hiy85WSOWo1WviMeAt2UcYdwReI8Gio3hYY5qxt+720=";
   };
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
