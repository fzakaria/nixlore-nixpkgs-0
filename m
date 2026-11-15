From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/35] lxqt.qterminal: 2.4.0 -> 2.5.0
Date: Sun, 15 Nov 2026 19:56:11 +0000
Message-ID: <588718.patch.766107e98f96@nixpkgs.nixlore.dev>
In-Reply-To: <588718@nixpkgs.nixlore.dev>
References: <588718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588718/commits/766107e98f964f6b6d03a98b4162d4cb11e62002
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/lxqt/qterminal/compare/2.4.0...2.5.0
---
 pkgs/desktops/lxqt/qterminal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/lxqt/qterminal/default.nix b/pkgs/desktops/lxqt/qterminal/default.nix
index b7b12e6fe7d3..b5afbc4f4543 100644
--- a/pkgs/desktops/lxqt/qterminal/default.nix
+++ b/pkgs/desktops/lxqt/qterminal/default.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation rec {
   pname = "qterminal";
-  version = "2.4.0";
+  version = "2.5.0";
 
   src = fetchFromGitHub {
     owner = "lxqt";
     repo = "qterminal";
     rev = version;
-    hash = "sha256-8Bp4ZZ/oi4p6pAo/vRAmeSu0tfWZBvTBZTrm4ppJwFU=";
+    hash = "sha256-PrAE2nDeIfNOQUzP2RfYnnTVgDSdANabp1FraQWpBzM=";
   };
 
   nativeBuildInputs = [
