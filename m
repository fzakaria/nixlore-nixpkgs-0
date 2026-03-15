From: "veyndan" <veyndan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnubg: 1.07.001 -> 1.08.003
Date: Sun, 15 Mar 2026 22:19:18 +0000
Message-ID: <500229.patch.5371f0121f02@nixpkgs.nixlore.dev>
In-Reply-To: <500229@nixpkgs.nixlore.dev>
References: <500229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500229/commits/5371f0121f02ba461a7f5602f4c0438cc71c4ca3
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnubg/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index 0452f83c0f7d..7635e0bad027 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   pkg-config,
+  flex,
   glib,
   python3,
   gtk2,
@@ -13,17 +14,18 @@
 
 stdenv.mkDerivation rec {
   pname = "gnubg";
-  version = "1.07.001";
+  version = "1.08.003";
 
   src = fetchurl {
     url = "mirror://gnu/gnubg/gnubg-release-${version}-sources.tar.gz";
-    hash = "sha256-cjmXKUGcrZ8RLDBmoS0AANpFCkVq3XsJTYkVUGnWgh4=";
+    hash = "sha256-b32WmxPP/3hvupD/jMXl1WS5f08Kppr+Tzg48YxEWXk=";
   };
 
   nativeBuildInputs = [
     copyDesktopItems
     pkg-config
     python3
+    flex
     glib
   ];
 
