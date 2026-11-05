From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] keepass: 2.61.1 -> 2.62
Date: Thu, 05 Nov 2026 03:23:07 +0000
Message-ID: <583441.patch.90e3142ae11b@nixpkgs.nixlore.dev>
In-Reply-To: <583441@nixpkgs.nixlore.dev>
References: <583441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583441/commits/90e3142ae11bec4c5dfdf13dcbc7a8ff3b262d0e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keepass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index d248a4a4977c..9f4a374c6f1f 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -51,11 +51,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "keepass";
-  version = "2.61.1";
+  version = "2.62";
 
   src = fetchurl {
     url = "mirror://sourceforge/keepass/KeePass-${finalAttrs.version}-Source.zip";
-    hash = "sha256-cRvZ7HB2ZhZ4Rp5Ruuh23rrAegjDLxscazuP5edhwTo=";
+    hash = "sha256-nAewU5oBPuXiKyb9gG5HLBhYvC8/eztEBvRAR3QmOsA=";
   };
 
   sourceRoot = ".";
