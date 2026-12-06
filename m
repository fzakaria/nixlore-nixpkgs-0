From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove Technical27
Date: Sun, 06 Dec 2026 03:46:26 +0000
Message-ID: <598190.patch.7521e98b22dd@nixpkgs.nixlore.dev>
In-Reply-To: <598190@nixpkgs.nixlore.dev>
References: <598190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598190/commits/7521e98b22dd63bc418130e807cfaa4c426dcb8d
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive.
---
 maintainers/maintainer-list.nix          | 5 -----
 pkgs/by-name/fc/fcitx5-m17n/package.nix  | 1 -
 pkgs/by-name/lu/lunar-client/package.nix | 1 -
 3 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9d26a12ce0fd..733483d1a036 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -29573,11 +29573,6 @@
     githubId = 164197;
     name = "techknowlogick";
   };
-  Technical27 = {
-    github = "Technical27";
-    githubId = 38222826;
-    name = "Aamaruvi Yogamani";
-  };
   technobaboo = {
     github = "technobaboo";
     githubId = 4541968;
diff --git a/pkgs/by-name/fc/fcitx5-m17n/package.nix b/pkgs/by-name/fc/fcitx5-m17n/package.nix
index ea1f36e4b98e..a822d406f097 100644
--- a/pkgs/by-name/fc/fcitx5-m17n/package.nix
+++ b/pkgs/by-name/fc/fcitx5-m17n/package.nix
@@ -52,7 +52,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fcitx/fcitx5-m17n";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      Technical27
       Holiu618
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/lu/lunar-client/package.nix b/pkgs/by-name/lu/lunar-client/package.nix
index acb281db9085..eeb939acc36e 100644
--- a/pkgs/by-name/lu/lunar-client/package.nix
+++ b/pkgs/by-name/lu/lunar-client/package.nix
@@ -33,7 +33,6 @@ appimageTools.wrapType2 (finalAttrs: {
     license = lib.licenses.unfree;
     mainProgram = "lunarclient";
     maintainers = with lib.maintainers; [
-      Technical27
       surfaceflinger
     ];
     platforms = [ "x86_64-linux" ];
