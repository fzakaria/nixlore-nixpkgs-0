From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] remnote: 1.26.30 -> 1.26.32
Date: Sat, 18 Jul 2026 12:47:12 +0000
Message-ID: <543223.patch.5b257825e2e5@nixpkgs.nixlore.dev>
In-Reply-To: <543223@nixpkgs.nixlore.dev>
References: <543223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543223/commits/5b257825e2e52a74761ee83d26cd47febf2ee41b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/remnote/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/remnote/package.nix b/pkgs/by-name/re/remnote/package.nix
index de725fd67f07..651da4ac1e95 100644
--- a/pkgs/by-name/re/remnote/package.nix
+++ b/pkgs/by-name/re/remnote/package.nix
@@ -7,10 +7,10 @@
 }:
 let
   pname = "remnote";
-  version = "1.26.30";
+  version = "1.26.32";
   src = fetchurl {
     url = "https://download2.remnote.io/remnote-desktop2/RemNote-${version}.AppImage";
-    hash = "sha256-GNUoyor7P3icfHurlwttn+TyAhiOvjYhFckMCiNW/Mk=";
+    hash = "sha256-NR6SdqtLyHLPLKedXIRADN6L/J5SWhnJkKNB4P3OmPM=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
