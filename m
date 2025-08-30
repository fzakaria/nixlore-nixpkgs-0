From: "Devan Carpenter" <git@dvn.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libnl-tiny: 2023-12-05 -> 2025-03-19
Date: Sat, 30 Aug 2025 02:19:02 +0000
Message-ID: <438485.patch.bdb0f63c2bf5@nixpkgs.nixlore.dev>
In-Reply-To: <438485@nixpkgs.nixlore.dev>
References: <438485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438485/commits/bdb0f63c2bf5d2a0b2279aec50147ba0d9f02aef
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnl-tiny/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libnl-tiny/package.nix b/pkgs/by-name/li/libnl-tiny/package.nix
index 9e4e635715bc..8310d4d75672 100644
--- a/pkgs/by-name/li/libnl-tiny/package.nix
+++ b/pkgs/by-name/li/libnl-tiny/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation {
   pname = "libnl-tiny";
-  version = "unstable-2023-12-05";
+  version = "0-unstable-2025-03-19";
 
   src = fetchgit {
     url = "https://git.openwrt.org/project/libnl-tiny.git";
-    rev = "965c4bf49658342ced0bd6e7cb069571b4a1ddff";
-    hash = "sha256-kegTV7FXMERW7vjRZo/Xp4cbSBZmynBgge2lK71Fx94=";
+    rev = "c0df580adbd4d555ecc1962dbe88e91d75b67a4e";
+    hash = "sha256-j5oIEbWqVWd7rNpCMm9+WZwud43uTGeHG81lmzQOoeY=";
   };
 
   nativeBuildInputs = [
@@ -31,7 +31,10 @@ stdenv.mkDerivation {
     description = "Tiny OpenWrt fork of libnl";
     homepage = "https://git.openwrt.org/?p=project/libnl-tiny.git;a=summary";
     license = licenses.gpl2Only;
-    maintainers = with maintainers; [ mkg20001 ];
+    maintainers = with maintainers; [
+      mkg20001
+      dvn0
+    ];
     platforms = platforms.linux;
   };
 }
