From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] intel-oneapi-toolkit: drop advisor deps
Date: Mon, 04 May 2026 22:42:01 +0000
Message-ID: <516662.patch.1756b3228c12@nixpkgs.nixlore.dev>
In-Reply-To: <516662@nixpkgs.nixlore.dev>
References: <516662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516662/commits/1756b3228c129906316b26c7e5958d42bb0edfe5
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../in/intel-oneapi-toolkit/package.nix       | 42 -------------------
 1 file changed, 42 deletions(-)

diff --git a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
index 3a5b18fb68a8..17bd42cac69f 100644
--- a/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
+++ b/pkgs/by-name/in/intel-oneapi-toolkit/package.nix
@@ -23,7 +23,6 @@
   level-zero,
   libdrm,
   elfutils,
-  libxxf86vm,
   libxrandr,
   libxfixes,
   libxext,
@@ -48,10 +47,6 @@
   bzip2,
   gdbm,
   libxcrypt-legacy,
-  freetype,
-  gtk2,
-  gdk-pixbuf,
-  fontconfig,
   libuuid,
   sqlite,
   libffi,
@@ -127,43 +122,6 @@ let
 
   # Figured out by looking at autoPatchelfHook failure output
   depsByComponent = rec {
-    advisor = [
-      libdrm
-      zlib
-      gtk2
-      gdk-pixbuf
-      at-spi2-atk
-      glib
-      pango
-      gdk-pixbuf
-      cairo
-      fontconfig
-      glib
-      freetype
-      libx11
-      libxxf86vm
-      libxext
-      libxcb
-      libxcomposite
-      libxdamage
-      libxfixes
-      libxrandr
-      nss
-      dbus
-      cups
-      libgbm
-      expat
-      libxkbcommon
-      eudev
-      alsa-lib
-      ncurses5
-      bzip2
-      libuuid
-      gdbm
-      libxcrypt-legacy
-      sqlite
-      nspr
-    ];
     dpcpp-cpp-compiler = [
       zlib
       level-zero
