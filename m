From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] cura-appimage: 5.14.0 -> 5.14.1
Date: Thu, 05 Feb 2026 16:52:48 +0000
Message-ID: <487343.patch.e580875ebd71@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/e580875ebd71cd4a8095203c7648ce239ef829db
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cura-appimage/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cura-appimage/package.nix b/pkgs/by-name/cu/cura-appimage/package.nix
index 4dd078f958ec..14ba7d344ce0 100644
--- a/pkgs/by-name/cu/cura-appimage/package.nix
+++ b/pkgs/by-name/cu/cura-appimage/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "cura-appimage";
-  version = "5.14.0";
+  version = "5.14.1";
 
   # Give some good names so the intermediate packages are easy
   # to recognise by name in the Nix store.
@@ -22,7 +22,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/Ultimaker/Cura/releases/download/${version}/Ultimaker-Cura-${version}-linux-X64.AppImage";
-    hash = "sha256-mIoqZ8zn7nubmoQ6rWXsR1TSzrCnLnDur4hLmVt1mQ8=";
+    hash = "sha256-/Ql59DrpAsqtcns5vXdNR4E4y5rtlajy8BF2bR2vlNg=";
   };
 
   appimageContents = appimageTools.extract {
