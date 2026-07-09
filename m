From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] rPackages.RGtk2: mostly fix dependencies
Date: Thu, 09 Jul 2026 14:50:10 +0000
Message-ID: <540016.patch.d8b9df54a6da@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/d8b9df54a6da085312bdd3d5b4699038eaf1c1d5
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ac791c4cfd94..ec41c0848036 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -732,7 +732,7 @@ let
       cmake
       pkg-config
     ];
-    RGtk2 = [ pkgs.gtk2.dev ];
+    RGtk2 = [ pkgs.pkg-config ];
     rhdf5 = [ pkgs.zlib ];
     Rhdf5lib = with pkgs; [
       cmake
@@ -1177,7 +1177,7 @@ let
       freetype.dev
       libpng.dev
     ];
-    RGtk2 = [ pkgs.pkg-config ];
+    RGtk2 = [ pkgs.gtk2 ];
     RProtoBuf = with pkgs; [
       protobuf
       abseil-cpp
