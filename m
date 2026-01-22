From: "a-kenji" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] status-im: 2.29.0 -> 2.36.1
Date: Thu, 22 Jan 2026 05:18:42 +0000
Message-ID: <482545.patch.32ac773c70eb@nixpkgs.nixlore.dev>
In-Reply-To: <482545@nixpkgs.nixlore.dev>
References: <482545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482545/commits/32ac773c70eba342e7839534c61d2ce6fd895d85
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/status-im/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/st/status-im/package.nix b/pkgs/by-name/st/status-im/package.nix
index f3e09bce7f96..80101217c0bc 100644
--- a/pkgs/by-name/st/status-im/package.nix
+++ b/pkgs/by-name/st/status-im/package.nix
@@ -6,16 +6,16 @@
   makeDesktopItem,
 }:
 let
-  version = "2.29.0";
-  commit = "f78ece";
+  version = "2.36.1";
+  commit = "ad089d";
 
   src = fetchzip {
-    name = "StatusIm-Desktop-v${version}-${commit}-x86_64.AppImage";
-    url = "https://github.com/status-im/status-desktop/releases/download/${version}/StatusIm-Desktop-v${version}-${commit}-x86_64.tar.gz";
-    hash = "sha256-i91E1eaN6paM+uZ8EvO1+Wj0Po9KnzQorG0tWKF4hn8=";
+    name = "StatusIm-Desktop-${version}-${commit}-x86_64.AppImage";
+    url = "https://github.com/status-im/status-desktop/releases/download/${version}/StatusIm-Desktop-${version}-${commit}-x86_64.tar.gz";
+    hash = "sha256-urBk1CqVRuBpXc8WAVyyzP1devK8NwbpbBJ+FPX1Awg=";
     stripRoot = false;
     postFetch = ''
-      mv $out/StatusIm-Desktop-v${version}-${commit}-x86_64.AppImage $TMPDIR/tmp
+      mv $out/StatusIm-Desktop-${version}-${commit}-x86_64.AppImage $TMPDIR/tmp
       rm -rf $out
       mv $TMPDIR/tmp $out
     '';
