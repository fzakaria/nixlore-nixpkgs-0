From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] libxfont_2: 2.0.9 -> 2.0.10
Date: Fri, 04 Dec 2026 11:44:55 +0000
Message-ID: <597473.patch.95467ced84ec@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/95467ced84ece783498bd07aadae9a4c0beed19b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114455.CCnVSeB7xeoJmsO5geppsSeTGB3DeUS05DsAVhpP0Bg@z>

announcement: https://lists.x.org/archives/xorg-announce/2026-November/003767.html
advisory: https://lists.x.org/archives/xorg-announce/2026-November/003765.html
(cherry picked from commit 571f9dd81d692e73d7f5010385cf03d7464cba09)
---
 pkgs/by-name/li/libxfont_2/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libxfont_2/package.nix b/pkgs/by-name/li/libxfont_2/package.nix
index 6395a409ba62..86ab393730b7 100644
--- a/pkgs/by-name/li/libxfont_2/package.nix
+++ b/pkgs/by-name/li/libxfont_2/package.nix
@@ -13,7 +13,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libxfont_2";
-  version = "2.0.9";
+  version = "2.0.10";
 
   outputs = [
     "out"
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://xorg/individual/lib/libXfont2-${finalAttrs.version}.tar.xz";
-    hash = "sha256-8EKjcGZoFee5Qem3AZAkdVvRxsKVSvv6UVrzeCUXmeI=";
+    hash = "sha256-zvH0rZzWn0ObsaxIS9yPnX+OcCFbktjKhrluMVE+X5w=";
   };
 
   strictDeps = true;
