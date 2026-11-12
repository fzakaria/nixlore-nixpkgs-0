From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fiddler-everywhere: 8.3.0 -> 8.4.0
Date: Thu, 12 Nov 2026 15:30:55 +0000
Message-ID: <587238.patch.06650c21cd87@nixpkgs.nixlore.dev>
In-Reply-To: <587238@nixpkgs.nixlore.dev>
References: <587238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587238/commits/06650c21cd87d4fc0e90e6131feb79dd852eaf06
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fiddler-everywhere/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/fiddler-everywhere/package.nix b/pkgs/by-name/fi/fiddler-everywhere/package.nix
index 1eb47bbe52d0..ba2b5f024383 100644
--- a/pkgs/by-name/fi/fiddler-everywhere/package.nix
+++ b/pkgs/by-name/fi/fiddler-everywhere/package.nix
@@ -8,10 +8,10 @@
 
 appimageTools.wrapType2 (finalAttrs: {
   pname = "fiddler-everywhere";
-  version = "8.3.0";
+  version = "8.4.0";
   src = fetchurl {
     url = "https://downloads.getfiddler.com/linux/fiddler-everywhere-${finalAttrs.version}.AppImage";
-    hash = "sha256-XDErnmHKpJjZCKffLRUhlJPg/4y+8b+BfmYySRFf6M8=";
+    hash = "sha256-po0Vb6HXmJfPB7XHhxd1vCdXy262YpRY4BwpwLObBrI=";
   };
 
   extraPkgs = pkgs: [ pkgs.icu ];
