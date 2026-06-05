From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] ideamaker: use qt5 instead of libsForQt5.qt5
Date: Fri, 05 Jun 2026 02:05:42 +0000
Message-ID: <528188.patch.cea626bd84d2@nixpkgs.nixlore.dev>
In-Reply-To: <528188@nixpkgs.nixlore.dev>
References: <528188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528188/commits/cea626bd84d2ff81b49864c6866f5f10ce8a795d
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 3cf22b635dc9..f4d55a9be41e 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -12,7 +12,7 @@
   lib,
   libGLU,
   libpsl,
-  libsForQt5,
+  qt5,
   libredirect,
   libx11,
   lz4,
@@ -55,8 +55,8 @@ stdenv.mkDerivation {
     gtk3
     nghttp2
     libpsl
-    libsForQt5.qtbase
-    libsForQt5.qt5.qtwayland
+    qt5.qtbase
+    qt5.qtwayland
   ];
 
   installPhase = ''
