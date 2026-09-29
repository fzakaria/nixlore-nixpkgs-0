From: "r-xyz" <100710244+r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ideamaker: revert update of libsForQt5 to qt5
Date: Tue, 29 Sep 2026 00:04:36 +0000
Message-ID: <568057.patch.8a84375fa9f5@nixpkgs.nixlore.dev>
In-Reply-To: <568057@nixpkgs.nixlore.dev>
References: <568057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568057/commits/8a84375fa9f51c0f36721bf96d9c221a6a2daca5
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/ideamaker/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index 4a43d157cdac..9e2308d02593 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -12,7 +12,7 @@
   lib,
   libGLU,
   libpsl,
-  libsForQt5,
+  qt5,
   libredirect,
   libvlc,
   libx11,
@@ -56,8 +56,8 @@ stdenv.mkDerivation {
     gtk3
     nghttp2
     libpsl
-    libsForQt5.qtbase
-    libsForQt5.qt5.qtwayland
+    qt5.qtbase
+    qt5.qtwayland
     libvlc
   ];
 
