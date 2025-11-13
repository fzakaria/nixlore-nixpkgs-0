From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] guile-ncurses: fix build, use ncurses abi v5
Date: Thu, 13 Nov 2025 16:16:26 +0000
Message-ID: <461293.patch.fc27f3d77c5f@nixpkgs.nixlore.dev>
In-Reply-To: <461293@nixpkgs.nixlore.dev>
References: <461293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461293/commits/fc27f3d77c5ff0530aae79825752017583721ef0
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/guile-ncurses/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gu/guile-ncurses/package.nix b/pkgs/by-name/gu/guile-ncurses/package.nix
index 1c0504966ec9..08b57ded2069 100644
--- a/pkgs/by-name/gu/guile-ncurses/package.nix
+++ b/pkgs/by-name/gu/guile-ncurses/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   guile,
   libffi,
-  ncurses,
+  ncurses5,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     guile
     libffi
-    ncurses
+    ncurses5
   ];
 
   configureFlags = [
