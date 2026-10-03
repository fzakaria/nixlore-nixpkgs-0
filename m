From: "es-sai-fi" <athousandheavenlycats@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vis: 0.9 -> 0.9-unstable-2026-10-03
Date: Sat, 03 Oct 2026 20:55:02 +0000
Message-ID: <569960.patch.9081d0138f57@nixpkgs.nixlore.dev>
In-Reply-To: <569960@nixpkgs.nixlore.dev>
References: <569960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569960/commits/9081d0138f5746158ff26a8eb5b0c7e5449649eb
X-GitHub-Login: es-sai-fi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vis/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/vi/vis/package.nix b/pkgs/by-name/vi/vis/package.nix
index 3623a49026ba..d29cb9b4addd 100644
--- a/pkgs/by-name/vi/vis/package.nix
+++ b/pkgs/by-name/vi/vis/package.nix
@@ -20,11 +20,11 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "vis";
-  version = "0.9";
+  version = "0.9-unstable-2026-10-03";
 
   src = fetchFromGitHub {
-    rev = "v${version}";
-    hash = "sha256-SYM3zlzhp3NdyOjtXc+pOiWY4/WA/Ax+qAWe18ggq3g=";
+    rev = "bd0bb3449e6eef991d507689c4bfba53c14fd9c5";
+    hash = "sha256-uRGTH5yQGo8O3LahArbSq1uLkH0LZ6rWJqa5S7P50Gg=";
     repo = "vis";
     owner = "martanne";
   };
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     ncurses
-    libtermkey
     luaEnv
     tre
   ]
@@ -80,7 +79,10 @@ stdenv.mkDerivation rec {
     description = "Vim like editor";
     homepage = "https://github.com/martanne/vis";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ ramkromberg ];
+    maintainers = with lib.maintainers; [
+      ramkromberg
+      es-sai-fi
+    ];
     platforms = lib.platforms.unix;
     mainProgram = "vis";
   };
