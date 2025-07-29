From: "Jan-Niklas Burfeind" <git@aiyionpri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] alfaview: add xcb-util-cursor dependency
Date: Tue, 29 Jul 2025 13:11:37 +0000
Message-ID: <429348.patch.0f3f6a9df50f@nixpkgs.nixlore.dev>
In-Reply-To: <429348@nixpkgs.nixlore.dev>
References: <429348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429348/commits/0f3f6a9df50fe02bbe76df2e16cc76d5a88bfca5
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in order to provide libxcb-cursor.so.0

Signed-off-by: Jan-Niklas Burfeind <git@aiyionpri.me>
---
 pkgs/by-name/al/alfaview/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/al/alfaview/package.nix b/pkgs/by-name/al/alfaview/package.nix
index 69b9f0873523..d84bb83bec68 100644
--- a/pkgs/by-name/al/alfaview/package.nix
+++ b/pkgs/by-name/al/alfaview/package.nix
@@ -21,6 +21,7 @@
   libgbm,
   openssl,
   systemd,
+  xcb-util-cursor,
   xorg,
 }:
 
@@ -59,6 +60,7 @@ stdenv.mkDerivation rec {
     openssl
     stdenv.cc.cc
     systemd
+    xcb-util-cursor
     xorg.libX11
     xorg.xcbutilwm
     xorg.xcbutilimage
