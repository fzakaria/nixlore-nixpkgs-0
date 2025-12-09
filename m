From: "Alexander Nabokikh" <alexander.nabokikh@olx.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kde-rounded-corners: 0.8.5 -> 0.8.6
Date: Tue, 09 Dec 2025 08:02:27 +0000
Message-ID: <469225.patch.73fabe0b60b6@nixpkgs.nixlore.dev>
In-Reply-To: <469225@nixpkgs.nixlore.dev>
References: <469225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469225/commits/73fabe0b60b68b13c05f69de47b98e80cdc4acad
X-GitHub-Login: AlexNabokikh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kde-rounded-corners/package.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/kd/kde-rounded-corners/package.nix b/pkgs/by-name/kd/kde-rounded-corners/package.nix
index 51849df7a489..4b258c03bfee 100644
--- a/pkgs/by-name/kd/kde-rounded-corners/package.nix
+++ b/pkgs/by-name/kd/kde-rounded-corners/package.nix
@@ -1,7 +1,6 @@
 {
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   kdePackages,
   libepoxy,
@@ -11,22 +10,15 @@
 
 stdenv.mkDerivation rec {
   pname = "kde-rounded-corners";
-  version = "0.8.5";
+  version = "0.8.6";
 
   src = fetchFromGitHub {
     owner = "matinlotfali";
     repo = "KDE-Rounded-Corners";
     rev = "v${version}";
-    hash = "sha256-ef63PVG0JOHY4zyq5M5oAAcxtfhm1XOvpsxgSeXvgDo=";
+    hash = "sha256-v/kobtUoWBbYP4iMiUqWNnpIYyu5CBmYHnwxfN4eoQ0=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/matinlotfali/KDE-Rounded-Corners/commit/5d63212e65ed06ca65a2a7f0ad2436045b839ddd.patch";
-      hash = "sha256-wfjxMKRmJu3gflldNvWLghw5oFyyxY2ml1lsl/TVzxI=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     kdePackages.extra-cmake-modules
