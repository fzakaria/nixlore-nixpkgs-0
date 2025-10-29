From: "chtc" <chtc@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haruna: 1.4.0 -> 1.6.0 Add kdsingleapplication to dependencies (it's required)
Date: Wed, 29 Oct 2025 19:12:24 +0000
Message-ID: <456800.patch.8783410e23d1@nixpkgs.nixlore.dev>
In-Reply-To: <456800@nixpkgs.nixlore.dev>
References: <456800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456800/commits/8783410e23d19e92ab30569436a6aca6c7749221
X-GitHub-Login: notchtc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/haruna/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/haruna/package.nix b/pkgs/by-name/ha/haruna/package.nix
index 467a6427dbeb..c29d6f1f0f31 100644
--- a/pkgs/by-name/ha/haruna/package.nix
+++ b/pkgs/by-name/ha/haruna/package.nix
@@ -5,6 +5,7 @@
   cmake,
   ffmpeg-headless,
   kdePackages,
+  kdsingleapplication,
   pkg-config,
   qt6,
   yt-dlp,
@@ -12,13 +13,13 @@
 
 stdenv.mkDerivation rec {
   pname = "haruna";
-  version = "1.4.0";
+  version = "1.6.0";
 
   src = fetchFromGitLab {
     owner = "multimedia";
     repo = "haruna";
     rev = "v${version}";
-    hash = "sha256-7983qZ7c3i8Ilyvu36t02zeIcVO96PXGNLH3wq6JsvI=";
+    hash = "sha256-pAFO6zclJNmHD91ady0vlnBg6ebSWMzJq7TZN/uBGnM=";
     domain = "invent.kde.org";
   };
 
@@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
     kdePackages.kxmlgui
     kdePackages.kdoctools
     kdePackages.mpvqt
+    kdsingleapplication
     qt6.qtbase
   ];
 
