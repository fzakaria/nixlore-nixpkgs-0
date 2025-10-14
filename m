From: "NullCube" <nullcub3@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/32] jstest-gtk: 2018-07-10 -> 0.1.1-unstable-2025-04-03
Date: Tue, 14 Oct 2025 20:04:00 +0000
Message-ID: <452043.patch.2e5fa04839ce@nixpkgs.nixlore.dev>
In-Reply-To: <452043@nixpkgs.nixlore.dev>
References: <452043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452043/commits/2e5fa04839ceeb2252df6c67c420dcef1b941428
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/js/jstest-gtk/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/js/jstest-gtk/package.nix b/pkgs/by-name/js/jstest-gtk/package.nix
index 1e84825b98f3..d7c9cd7264c8 100644
--- a/pkgs/by-name/js/jstest-gtk/package.nix
+++ b/pkgs/by-name/js/jstest-gtk/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   lib,
-  fetchFromGitLab,
+  fetchFromGitHub,
   cmake,
   pkg-config,
   gtkmm3,
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "jstest-gtk";
-  version = "2018-07-10";
+  version = "0.1.1-unstable-2025-04-03";
 
-  src = fetchFromGitLab {
-    owner = "jstest-gtk";
+  src = fetchFromGitHub {
+    owner = "Grumbel";
     repo = "jstest-gtk";
-    rev = "62f6e2d7d44620e503149510c428df9e004c9f3b";
-    sha256 = "0icbbhrj5aqljhiavdy3hic60vp0zzfzyg0d6vpjaqkbzd5pv9d8";
+    rev = "92bdf8e945a6d14fdd0aa6fa961f6da34f5ac810";
+    sha256 = "sha256-ypGMxN0k+Y72Hjk5OKJMdc4mci38xg3DJYkboOpa/fs=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
       buttons and axis are pressed, a way to remap axis and buttons and a way
       to calibrate your joystick.
     '';
-    homepage = "https://jstest-gtk.gitlab.io/";
+    homepage = "https://github.com/Grumbel/jstest-gtk";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ wucke13 ];
     platforms = platforms.linux;
