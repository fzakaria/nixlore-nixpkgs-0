From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] qt6.qtbase: add libgbm dependency
Date: Tue, 07 Oct 2025 17:12:40 +0000
Message-ID: <449572.patch.60e9798ba5e3@nixpkgs.nixlore.dev>
In-Reply-To: <449572@nixpkgs.nixlore.dev>
References: <449572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449572/commits/60e9798ba5e36c7c7e6baafc8dad7b146bc06639
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Used for EGLFS GBM backend.
---
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 5b5e987d9ef7..41884d523fc3 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -29,6 +29,7 @@
   vulkan-loader,
   libthai,
   libdrm,
+  libgbm,
   libdatrie,
   lttng-ust,
   libepoxy,
@@ -133,6 +134,7 @@ stdenv.mkDerivation rec {
     lttng-ust
     libthai
     libdrm
+    libgbm
     libdatrie
     udev
     # Text rendering
