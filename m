From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] rPackages.tiff: fix dependencies
Date: Fri, 10 Jul 2026 20:13:21 +0000
Message-ID: <540492.patch.13a979daf4c4@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/13a979daf4c41dbfd634e4219dcefad59350b029
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 01083e7fa9c2..895b4e4bdfcb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -952,7 +952,6 @@ let
     tesseract = [ pkgs.pkg-config ];
     textshaping = [ pkgs.pkg-config ];
     themetagenomics = [ pkgs.zlib.dev ];
-    tiff = [ pkgs.libtiff.dev ];
     tinyimg = with pkgs; [
       cargo
       rustc
@@ -1599,6 +1598,7 @@ let
     ];
     tfevents = [ pkgs.protobuf ];
     tidypopgen = [ pkgs.zlib.dev ];
+    tiff = [ pkgs.libtiff ];
     tikzDevice = with pkgs; [
       which
       texliveMedium
