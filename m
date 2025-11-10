From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: fix application launch failure
Date: Mon, 10 Nov 2025 22:48:19 +0000
Message-ID: <460495.patch.f9d36b181dc0@nixpkgs.nixlore.dev>
In-Reply-To: <460495@nixpkgs.nixlore.dev>
References: <460495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460495/commits/f9d36b181dc00ce614f7783f22a85794c4e61412
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haruna/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
index 9da98a615246..afc53376e9cb 100644
--- a/pkgs/by-name/ha/haruna/package.nix
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.breeze
     kdePackages.qqc2-desktop-style
     yt-dlp
-
     ffmpeg-headless
     kdsingleapplication
     libass
@@ -49,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.kxmlgui
     kdePackages.kdoctools
     kdePackages.mpvqt
+    kdePackages.kitemmodels
     qt6.qtbase
   ];
 
