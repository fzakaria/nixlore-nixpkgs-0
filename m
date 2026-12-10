From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snis-unwrapped: 1.1.1 -> 1.1.2
Date: Thu, 10 Dec 2026 20:03:05 +0000
Message-ID: <600475.patch.610bc91e480f@nixpkgs.nixlore.dev>
In-Reply-To: <600475@nixpkgs.nixlore.dev>
References: <600475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600475/commits/610bc91e480f5003744f73ee424a56abefd4e0df
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/sn/snis-unwrapped/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snis-unwrapped/package.nix b/pkgs/by-name/sn/snis-unwrapped/package.nix
index e92f139dfafe..7d2cd16ea83d 100644
--- a/pkgs/by-name/sn/snis-unwrapped/package.nix
+++ b/pkgs/by-name/sn/snis-unwrapped/package.nix
@@ -13,6 +13,7 @@
   makeWrapper,
   lua5_2,
   glew,
+  ncurses,
   openssl,
   picotts,
   alsa-utils,
@@ -27,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "snis";
-  version = "1.1.1";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "smcameron";
     repo = "space-nerds-in-space";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WRynZgJV++Jajt0vLUSGuJJ5A8IPxc7idp/g4W30Hy0=";
+    hash = "sha256-NVvA4c4IlNOwAEChmoV/ghxWllEQWCRWkqIuG4q64qo=";
   };
 
   enableParallelBuilding = true;
@@ -73,6 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libopus
     libxcrypt-legacy
     curlMinimal
+    ncurses
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
