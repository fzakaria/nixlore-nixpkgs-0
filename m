From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.26.20 -> 1.26.30
Date: Thu, 09 Jul 2026 14:43:30 +0000
Message-ID: <540012.patch.e559f917d674@nixpkgs.nixlore.dev>
In-Reply-To: <540012@nixpkgs.nixlore.dev>
References: <540012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540012/commits/e559f917d674c0bea68d8db3734214db61ee1fcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index 861fa3bea102..de725fd67f07 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "remnote";
-  version = "1.26.20";
+  version = "1.26.30";
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${version}.AppImage";
-    hash = "sha256-3/gb/7LO18exAmFYzzfJM7lCbMPrVqCcD32LfkVIO5g=";
+    hash = "sha256-GNUoyor7P3icfHurlwttn+TyAhiOvjYhFckMCiNW/Mk=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
