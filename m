From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] homeB
Date: Sun, 23 Nov 2025 23:19:00 +0000
Message-ID: <464410.patch.06392f574b1e@nixpkgs.nixlore.dev>
In-Reply-To: <464410@nixpkgs.nixlore.dev>
References: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410/commits/06392f574b1e5eaab6597a21e75811ec7c1f1cbe
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bam/package.nix        | 2 +-
 pkgs/by-name/ba/bash_unit/package.nix  | 1 +
 pkgs/by-name/bg/bgs/package.nix        | 1 +
 pkgs/by-name/bl/blktrace/package.nix   | 1 +
 pkgs/by-name/bs/bsd-finger/package.nix | 1 +
 5 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index 21493a5530b1..935611edc176 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation rec {
     ];
     platforms = platforms.linux;
     license = licenses.zlib;
-    downloadPage = "http://matricks.github.com/bam/";
+    homepage = "http://matricks.github.com/bam/";
   };
 }
diff --git a/pkgs/by-name/ba/bash_unit/package.nix b/pkgs/by-name/ba/bash_unit/package.nix
index 5a1e0c3638ac..749d8d0109a9 100644
--- a/pkgs/by-name/ba/bash_unit/package.nix
+++ b/pkgs/by-name/ba/bash_unit/package.nix
@@ -46,6 +46,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Bash unit testing enterprise edition framework for professionals";
+    homepage = "https://github.com/bash-unit/bash_unit";
     maintainers = with maintainers; [ pamplemousse ];
     platforms = platforms.all;
     license = licenses.gpl3Plus;
diff --git a/pkgs/by-name/bg/bgs/package.nix b/pkgs/by-name/bg/bgs/package.nix
index c37dfa311cbe..812dc4ed4d9e 100644
--- a/pkgs/by-name/bg/bgs/package.nix
+++ b/pkgs/by-name/bg/bgs/package.nix
@@ -32,6 +32,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Extremely fast and small background setter for X";
+    homepage = "https://github.com/Gottox/bgs";
     license = licenses.mit;
     platforms = platforms.linux;
     maintainers = with maintainers; [ pSub ];
diff --git a/pkgs/by-name/bl/blktrace/package.nix b/pkgs/by-name/bl/blktrace/package.nix
index d08a341860f4..452c516b4ffb 100644
--- a/pkgs/by-name/bl/blktrace/package.nix
+++ b/pkgs/by-name/bl/blktrace/package.nix
@@ -25,6 +25,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Block layer IO tracing mechanism";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/axboe/blktrace.git/about/";
     maintainers = with maintainers; [ nickcao ];
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
diff --git a/pkgs/by-name/bs/bsd-finger/package.nix b/pkgs/by-name/bs/bsd-finger/package.nix
index 8f0a22079ca3..cefe6d9e8dee 100644
--- a/pkgs/by-name/bs/bsd-finger/package.nix
+++ b/pkgs/by-name/bs/bsd-finger/package.nix
@@ -196,6 +196,7 @@ stdenv.mkDerivation (finalAttrs: {
         "daemon" = "Remote user information server";
       }
       .${buildProduct};
+    homepage = "https://salsa.debian.org/debian/bsd-finger";
     license = lib.licenses.bsdOriginal;
     mainProgram =
       {
